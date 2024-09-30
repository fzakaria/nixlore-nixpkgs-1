From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: `lib.nixpkgs.mkPkgs`
Date: Mon, 30 Sep 2024 15:50:00 +0000
Message-ID: <345459.rc1781379209@nixpkgs.nixlore.dev>
In-Reply-To: <345459.patch.eaa3ff4461fb@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev> <345459.patch.eaa3ff4461fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459#discussion_r1781379209
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -49,16 +68,42 @@ let # Rename the function arguments
> [...]
> +      nixpkgs: You have specified hostPlatform, but also one of the system, localSystem, or crossSystem.
> +      Mixing legacy system arguments and hostPlatform is not supported.
> +      ${if intentToCrossCompile then ''
> +        For cross compilation, please specify the nixpkgs arguments
> +          - hostPlatform: the platform on which the packages will run
> +          - buildPlatform: the platform on which the derivations are built
> +      '' else ""}
> +      If you are not cross-compiling, please specify only hostPlatform.

This conflicts with like 89 above where it implies you can set both `hostPlatform` and `buildPlatform` it's just that `buildPlatform` = `hostPlatform` by default so you don't need to set it.
