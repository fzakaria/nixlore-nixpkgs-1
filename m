From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 07:39:40 +0000
Message-ID: <403862.rc2072544605@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072373656@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072373656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072544605
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  callPackage,
> +  buildExamples ? false,
> +  buildTests ? false,
> +  buildAll ? false,
> +}:

> ```diff
> + withStatic ? stdenv.hostPlatform.isStatic,
> + withShared ? !withStatic
> ```

Static library(and shared too) is required for building examples, tests, and for build-all option.
From what I gather, `stdenv.hostPlatform.isStatic` is false in common case. So to be able to build tests & co we will need set `withStatic` manually.

Can we mark withStatic(withShared too) as true by default or there is another approach to resolve this?

Thanks.
