From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 13 Aug 2024 10:42:12 +0000
Message-ID: <307528.rc1715076623@nixpkgs.nixlore.dev>
In-Reply-To: <307528.rc1714492267@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev> <307528.rc1714492267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#discussion_r1715076623
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -254,5 +276,62 @@ in
>        "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
>        "R! /nix/var/nix/temproots             -    -    -    - -"
>      ];
> +
> +    boot.initrd.systemd = {
> +      additionalUpstreamUnits = [

We pull that in already in [boot/systemd.nix](https://github.com/NixOS/nixpkgs/blob/102b1152a6ea69f4be9d66bde3cb3141d5642b6c/nixos/modules/system/boot/systemd.nix#L56). I'll move it here to tmpfiles.nix, seems appropriate.
