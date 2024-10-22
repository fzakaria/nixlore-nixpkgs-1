From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Ksplash stuck
Date: Tue, 22 Oct 2024 17:42:55 +0000
Message-ID: <350182.c2429884391@nixpkgs.nixlore.dev>
In-Reply-To: <350182@nixpkgs.nixlore.dev>
References: <350182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350182#issuecomment-2429884391
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hacky workaround for home-manager: (assuming `dbus-send` is in `/etc/profiles/per-user/user/bin/dbus-send`)
```
 home.file."/home/user/.config/systemd/user/plasma-ksplash-ready.service.d/override.conf" = {
    # fix bug where splash screen doesn't disappear
    text = ''
      [Service]
      ExecStart=/etc/profiles/per-user/user/bin/dbus-send --session --reply-timeout=1 --type=method_call --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
    '';
  };
```
