From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Thu, 03 Apr 2025 14:19:36 +0000
Message-ID: <391887.rc2027112455@nixpkgs.nixlore.dev>
In-Reply-To: <391887.patch.eb6cf22e8ee7@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev> <391887.patch.eb6cf22e8ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887#discussion_r2027112455
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
> @@ -10,21 +10,20 @@
> [...]
> -        gcclib = "${lib.getLib stdenv.cc.cc}/lib";
> -        sha256 = "sha256-28dmdnJf+qh9r3F0quwlYXB/UqcOzcHzuzFq8vt2bf0=";
> -        webarchive = "20220519080430";
> -      };
> +
> +  p = if stdenv.hostPlatform.is64bit then {
> +      arch = "x86_64";
> +      gcclib = "${lib.getLib stdenv.cc.cc}/lib";

Compared to before, here it was `lib64`. Is this change intentional ?
