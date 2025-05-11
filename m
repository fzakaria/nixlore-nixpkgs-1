From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 23:49:22 +0000
Message-ID: <406207.rc2083653312@nixpkgs.nixlore.dev>
In-Reply-To: <406207.rc2083569426@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.rc2083569426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083653312
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -52,12 +52,27 @@ let
> [...]
> +      in
> +      lib.concatMap (
> +        package: lib.optionals (satisfiesCudaVersion package) [ ({ inherit redistArch; } // package) ]
> +      ) packages
> +    ) redistArchs;
> +
> +  packageOlder = p1: p2: lib.versionOlder p1.version p2.version;
> +  packageSupportedPlatform = p: p.redistArch == redistArch;

I'd say look more closely at the current version since it makes sure that the incompatible package used at least matches the version.
