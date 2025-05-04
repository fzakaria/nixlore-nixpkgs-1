From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 13:44:08 +0000
Message-ID: <403862.rc2072622376@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072373656@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072373656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072622376
X-GitHub-Login: bengsparks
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

Hm, I see. What an interesting test setup 😄 you could set `doCheck = withStatic && withShared`.
This would play together nicely with `(lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)`
