From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp - pdf annotation tool can't export pdf (cairo error)
Date: Thu, 13 Feb 2025 08:52:30 +0000
Message-ID: <365575.c2655912228@nixpkgs.nixlore.dev>
In-Reply-To: <365575@nixpkgs.nixlore.dev>
References: <365575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365575#issuecomment-2655912228
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I am using Xournal++ PDF export on a not-NixOS-but-close following `master`; 1.2.5 works fine for me including PDF export, just checked `/nix/store/l6kf6zsyq2lplrildfbhbimkplxn8zvq-xournalpp-1.2.5/bin/xournalpp`)

> Also does not work for me on 1.2.4, 1.2.5 and the Flatpak version https://flathub.org/apps/com.github.xournalpp.xournalpp, tested both on X and Wayland under Gnome 47

I am using `NixOS 24.11 (Vicuna)` and using the unstable channel like this in `/etc/nixos/configuration.nix` makes the pdf export work for me:
```
  nixpkgs.overlays = [
    (self: super: {
      # Override xournalpp with the version from the unstable release
      xournalpp = (import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/master.tar.gz";
      }) {}).xournalpp;
    })
  ];
```
This is installing Xournal++ version 1.2.5.
