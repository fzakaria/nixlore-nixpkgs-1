From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Fri, 25 Oct 2024 17:22:32 +0000
Message-ID: <320264.rc1817084092@nixpkgs.nixlore.dev>
In-Reply-To: <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev> <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#discussion_r1817084092
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
> @@ -1,7 +1,19 @@
> [...]
> -
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  ant,
> +  jdk8,

Please reverse this part. It breaks backwards compatibility with the override signature from the previous, meaning derivations which performed an `.override { jdk = ...; }` will no longer function.

Instead, leave `jdk` hanging and set it in the original `pkgs/top-level/all-packages.nix`. You can see more information and how and why this is done in the `pkgs/by-name/README`
