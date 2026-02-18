From: "Carl-Llewellyn" <Carl-Llewellyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus opens twice when opened from Firefox
Date: Wed, 18 Feb 2026 02:32:43 +0000
Message-ID: <409003.c3918157368@nixpkgs.nixlore.dev>
In-Reply-To: <409003@nixpkgs.nixlore.dev>
References: <409003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409003#issuecomment-3918157368
X-GitHub-Login: Carl-Llewellyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a hacky solution to this.

Firefox uses: `org.freedesktop.FileManager1` as the first file manager, which is set here:

```
/usr/share/dbus-1/services/org.freedesktop.FileManager1.service

[D-BUS Service]
Name=org.freedesktop.FileManager1
Exec=/usr/bin/nautilus --gapplication-service
```

The thing is about this is that it is _sloow_ to start up. So, the reason that firefox is spawning two windows is because there is a timeout and a fallback under `widget.gtk.file-manager-show-items-timeout-ms` which you can set in `about:config`.

I believe that when that timeout is over it will attempt to call some fallback that isn't on the dbus. Or it just retries the same open command.

**You could increase that number and it should fix the two window issue**. **Note that you may or may not need to restart Firefox for it to take effect.**

However, for me I also wanted to figure out how to make it open faster cos it was slow as hell. 

The reason that it sometimes happens is because `org.freedesktop.FileManager1` goes "cold" when nautilus exits and isn't used for x amount of time. So, this means that the service has to start up all over again and it clears `org.freedesktop.FileManager1`.

On my system if I open nautilus without disabling vulkan it's slow. So, for the dbus I set this in the nautilus service dbus:

```
~/.local/share/dbus-1/services/org.freedesktop.FileManager1.service

[D-BUS Service]
Name=org.freedesktop.FileManager1
Exec=/usr/bin/env GTK_THEME=adw-gtk3-dark GDK_DISABLE=vulkan nautilus --gapplication-service
```

Note that you should do this in your user overrides otherwise it will be overwritten on an update.

It seems to be faster. It at least isn't doing the double windows anymore so it isn't hitting the timeout.

Still not as fast as I'd like.

So, I have this service:

```
[Unit]
Description=Nautilus background service
After=graphical-session.target
PartOf=graphical-session.target

[Service]
Type=simple
ExecStart=/usr/bin/env GTK_THEME=adw-gtk3-dark GDK_DISABLE=vulkan nautilus --gapplication-service
Restart=always
RestartSec=2

[Install]
WantedBy=default.target
```

This keeps the service in memory and therefore always setting  `org.freedesktop.FileManager1`. At least _mostly_ as it will have brief moments where it's restarting. However, with the dbus override it shouldn't be noticeable.

It's not ideal because it is starting nautilus constantly... but it does keep nautilus snappy and solves the issue.
