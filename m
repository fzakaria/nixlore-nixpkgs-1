From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnd: init at 0.19
Date: Sat, 10 May 2025 12:27:20 +0000
Message-ID: <405806.rc2083131506@nixpkgs.nixlore.dev>
In-Reply-To: <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
References: <405806@nixpkgs.nixlore.dev> <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405806#discussion_r2083131506
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  pkgsCross,
> +}:
> +let
> +  musl = pkgsCross.musl64;
> +  rust = musl.rustPlatform;

```suggestion
  inherit (pkgsCross.musl64) rustPlatform;
```
