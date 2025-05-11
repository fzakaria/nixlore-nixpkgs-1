From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 17:28:21 +0000
Message-ID: <406207.rc2083578862@nixpkgs.nixlore.dev>
In-Reply-To: <406207.rc2083569426@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.rc2083569426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083578862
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

Re-introduced `allReleases` and introduced `allReleases'` to make it more clear what's happening.
