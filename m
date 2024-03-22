From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Fri, 22 Mar 2024 00:13:05 +0000
Message-ID: <296866.c2014088846@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2014088846
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this change cherry-picked, it looks like enabling multiple windowmanagers still fails:
```
       error: The option `programs.gnupg.agent.pinentryPackage' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/952zhqw205fhidfm2v4wdq7b9ym1m6iw-source/nixos/modules/services/x11/desktop-managers/xfce.nix': <derivation pinentry-gtk2-1.2.1>
       - In `/nix/store/952zhqw205fhidfm2v4wdq7b9ym1m6iw-source/nixos/modules/programs/wayland/sway.nix': <derivation pinentry-gnome3-1.2.1>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
