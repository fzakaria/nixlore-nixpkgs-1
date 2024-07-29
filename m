From: "thibautbenjamin" <thibautbenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 19:34:54 +0000
Message-ID: <330379.c2256749518@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2256749518
X-GitHub-Login: thibautbenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think you misunderstood my issue a little bit: my laptop is working fine on any commit before [`7c3815a` (#279789)](https://github.com/NixOS/nixpkgs/pull/279789/commits/7c3815ab71cf6819c0aefb7eba4b4f2be2e85997), but this commit is what makes the issue appear for me.

I just did the kernel rebuild now, and did not solve the issue (expected if I understand the situation correctly).

However something weird happened: I changed my config so that I get logged in directly in my user on boot (I was using gdm before). With this change, I noticed that my laptop indeed boots properly, as my external monitor is working properly and display my screen as usual.

The screen of my laptop however is still completely black and buggy, so it does appear to be a GPU issue. Juming to a tty does not solve the issue, the primary screen is still bugged out despite not using a graphical environment.But this means that I have now access to the system while it's broken and can display some logs.

I ran `journalctl -xe | grep error`, which only gave me the following output, which I believe is unrelated:
```
Jul 29 20:16:52 nixos udiskie[3399]: gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UDisks2 was not provided by any .service files (2)
```
I had noticed previously an `edid` related error in journalctl which seems to have disappeared with the aforementioned fix. However, my laptop was working fine with the issue before the fix and is not working with the fix, despite the error message being gone.

I don't have much experience dealing with this stuff, but I would be happy to help.

(I am guessing that as a temporary workaround I can probably use the suggested fix and replace the `yes` by a `no`, so I'll try that now, given that I can jump into the version that broken on my end quickly as it is cached)
