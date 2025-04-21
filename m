From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.stable.nix-fast-build: init
Date: Mon, 21 Apr 2025 21:48:49 +0000
Message-ID: <396601.rc2053035283@nixpkgs.nixlore.dev>
In-Reply-To: <396601.rc2051592913@nixpkgs.nixlore.dev>
References: <396601@nixpkgs.nixlore.dev> <396601.rc2051592913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396601#discussion_r2053035283
X-GitHub-Login: 9999years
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

I think so; `self.nix-fast-build.override { nix = self.lix; }` or something like that.

In the future I think we want to have overlays which set `nix = lix` but I think this is fine for now.
