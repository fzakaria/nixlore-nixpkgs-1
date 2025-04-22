From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.stable.nix-fast-build: init
Date: Tue, 22 Apr 2025 01:52:06 +0000
Message-ID: <396601.rc2053192876@nixpkgs.nixlore.dev>
In-Reply-To: <396601.rc2051592913@nixpkgs.nixlore.dev>
References: <396601@nixpkgs.nixlore.dev> <396601.rc2051592913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396601#discussion_r2053192876
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -85,6 +85,8 @@ let
>          nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
>            stdenv = lixStdenv;
>          };
> +
> +        nix-fast-build = self.callPackage ../../../../pkgs/by-name/ni/nix-fast-build/package.nix { };

I went with the path import (as ugly as it looks) so that we get the automatic scope inheritance; yes we can manually `.override { nix = self.lix; }` but then we'd also have to remember to include `inherit (self) nix-eval-jobs;` and every other possible input which recursively might depend on something in the scope... _and_ if the original derivation changes we'd also have to keep up with it there...

But its also not fool proof so I'm open to switching with `.override` for now until there's a more general-purpose overlay available
