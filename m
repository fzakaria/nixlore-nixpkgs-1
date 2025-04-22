From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.stable.nix-fast-build: init
Date: Tue, 22 Apr 2025 14:32:49 +0000
Message-ID: <396601.rc2054253132@nixpkgs.nixlore.dev>
In-Reply-To: <396601.rc2051592913@nixpkgs.nixlore.dev>
References: <396601@nixpkgs.nixlore.dev> <396601.rc2051592913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396601#discussion_r2054253132
X-GitHub-Login: pbsds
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

is it possible to override `nix=lix` on the whole of `pkgs` and inherit from that here as some sort of whitelist? e.g. `inherit (pkgsWithLix) nix-eval-jobs nix-fast-build;`
