From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 02:48:02 +0000
Message-ID: <414558.rc2492664118@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2491317942@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2491317942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2492664118
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -335,6 +335,25 @@ rec {
> [...]
> +      let
> +        bintools = stdenv.cc.bintools.override {
> +          extraBuildCommands = ''
> +            wrap ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +          '';
> +        };

Mold does this
https://github.com/NixOS/nixpkgs/blob/c81871f789d41b4627e77eb5c7a4bc9fa6f4e069/pkgs/top-level/all-packages.nix#L6616-L6622
