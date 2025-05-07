From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 23:02:18 +0000
Message-ID: <404973.rc2078610360@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078591052@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078591052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078610360
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -40,6 +41,9 @@ let
>  
>    inherit (stdenv) hostPlatform;
>  
> +  # Override function for the package.
> +  maybeOverride = overrides.${pname} or null;

Alright second attempt at interpretation: "fixups" are "early overrides", in the sense that they are applied before we create `.override`
