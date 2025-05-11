From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 17:33:32 +0000
Message-ID: <406207.rc2083579780@nixpkgs.nixlore.dev>
In-Reply-To: <406207.rc2083569426@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.rc2083569426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083579780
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

By "previous" I meant the one you introduced in the previous PR, where you only keep the matching platform's packages. That part looked fairly simple and comprehensible, we could keep it and append just one potentially-unsupported package at the end
