From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-stack: add zlib to build input to fix darwin build
Date: Wed, 25 Jun 2025 04:14:20 +0000
Message-ID: <419580.rc2165671834@nixpkgs.nixlore.dev>
In-Reply-To: <419580.patch.d5dae0aba2c2@nixpkgs.nixlore.dev>
References: <419580@nixpkgs.nixlore.dev> <419580.patch.d5dae0aba2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419580#discussion_r2165671834
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-stack/package.nix b/pkgs/by-name/gi/git-stack/package.nix
> @@ -27,6 +28,12 @@ rustPlatform.buildRustPackage rec {
>      package = git-stack;
>    };
>  
> +  buildInputs =

Could you please move the build inputs above `doCheck`? Then the derivation follows the logical steps checkout - build - test.
