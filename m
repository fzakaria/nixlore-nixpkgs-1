From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 17:36:01 +0000
Message-ID: <376988.rc1941608807@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1938461613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1938461613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941608807
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -416,6 +404,18 @@ in
>              ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.config.files}
>            '';
>          }
> +        {
> +          assertion =
> +            (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.buildPlatform -> !(cfg.buildPlatform ? parsed))

The important part is, that it must be possible to pass the inputs to the module (localSystem, crossSystem, buildPlatform, hostPlatform) onwards **unchanged**.

No matter what you do as `apply`, it will always break this premise, as soon as a second layer is involved. I tried adding `rawValue` in eec21001b0f7961cb84fe40512e8238ec3effb87 to avoid touching `apply`, but that didn't work out.

But there is really no need to be able to access `config.nixpkgs.buildPlatform` etc. at all - you can get that information from `pkgs.stdenv.buildPlatform` etc, right?
