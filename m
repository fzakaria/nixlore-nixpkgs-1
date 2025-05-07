From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 22:44:20 +0000
Message-ID: <404973.rc2078591052@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078591052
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

Now this is kind of different from `overrides.nix` in the sense that we have an attribute `cudnn_8_9`, and you'd expect that adding `overrides/cudnn_8_9.nix` would affect it but it won't.

However, exactly because the "cudnn.nix" "fixup" is applied to all instances of "cudnn" coming from manifests (EDIT: and because the two kinds of overriding do not commute), the semantics here is different from "just apply overrides to attributes in the very last step of composition"
