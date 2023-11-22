From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: look for files in `targetOffset`
Date: Wed, 22 Nov 2023 12:05:06 +0000
Message-ID: <267550.rc1401946684@nixpkgs.nixlore.dev>
In-Reply-To: <267550.rc1393422481@nixpkgs.nixlore.dev>
References: <267550@nixpkgs.nixlore.dev> <267550.rc1393422481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267550#discussion_r1401946684
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix

i've seen this failure recently, without the vala patch. i notice in pipewire that the ffado component is conditional:
```nix
ffadoSupport ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
```
yet here we are building ffado, presumably for pipewire, and getting the same type of error as back when this was unconditional. maybe https://github.com/NixOS/nixpkgs/pull/242782 has some hints.
