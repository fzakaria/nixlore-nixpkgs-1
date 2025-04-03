From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Thu, 03 Apr 2025 14:26:17 +0000
Message-ID: <391887.rc2027128269@nixpkgs.nixlore.dev>
In-Reply-To: <391887.rc2027112455@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev> <391887.rc2027112455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887#discussion_r2027128269
X-GitHub-Login: Andrew15-5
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

Isn't this mentioned in the [OP](https://github.com/NixOS/nixpkgs/pull/391887#issue-2938873363)?
