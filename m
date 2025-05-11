From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 16:41:14 +0000
Message-ID: <406207.rc2083569426@nixpkgs.nixlore.dev>
In-Reply-To: <406207.patch.19d4f53b72f8@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.patch.19d4f53b72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083569426
X-GitHub-Login: SomeoneSerge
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

Or you keep the previous version but rename it to `allPackages'`, and add `allPackages = allPackages' ++ [(head ...)]` where `...` is flattened `releases`. The previous `filter` was more readable than 2x concatMap
