From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: init at 1.0.0
Date: Tue, 11 Mar 2025 18:01:14 +0000
Message-ID: <389030.rc1989863213@nixpkgs.nixlore.dev>
In-Reply-To: <389030.patch.c39f334e8682@nixpkgs.nixlore.dev>
References: <389030@nixpkgs.nixlore.dev> <389030.patch.c39f334e8682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389030#discussion_r1989863213
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  perl,
> +  git,
> +}:
> +rustPlatform.buildRustPackage rec {

You can use `finalAttrs` to make overriding easier

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
