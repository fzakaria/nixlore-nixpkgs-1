From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicate pinentryPackage in Plasma6 and XServer in f471be9 in `nixos-unstable-small`
Date: Fri, 22 Mar 2024 08:46:09 +0000
Message-ID: <296797.c2014626887@nixpkgs.nixlore.dev>
In-Reply-To: <296797@nixpkgs.nixlore.dev>
References: <296797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296797#issuecomment-2014626887
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while it looks like this fixes xserver and plasma6 conflicting, it seems having multiple window managers enabled may still be problematic:
```
       error: The option `programs.gnupg.agent.pinentryPackage' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/952zhqw205fhidfm2v4wdq7b9ym1m6iw-source/nixos/modules/services/x11/desktop-managers/xfce.nix': <derivation pinentry-gtk2-1.2.1>
       - In `/nix/store/952zhqw205fhidfm2v4wdq7b9ym1m6iw-source/nixos/modules/programs/wayland/sway.nix': <derivation pinentry-gnome3-1.2.1>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
Do you want to fix that as part of this issue or should I create a separate issue?
