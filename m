From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:09:22 +0000
Message-ID: <330567.rc1894981867@nixpkgs.nixlore.dev>
In-Reply-To: <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894981867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-attrpaths-parallel.nix b/pkgs/top-level/release-attrpaths-parallel.nix
> @@ -18,7 +19,12 @@ let
> [...]
>      inherit path;
> -    inherit checkMeta includeBroken systems;
> +    inherit
> +      checkMeta
> +      includeBroken
> +      includeSubpackages
> +      systems
> +      ;

I assume that `release-attrpaths-parallel.nix` is only run by nix/eval, while `release-outpaths.nix` is also run by hydra?

If so, I think we should add `includeSubpackages` here like `includeSubpackages = true;` and don't take an argument for it in this file.
