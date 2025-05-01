From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.6.1 -> 3.8.6
Date: Thu, 01 May 2025 20:34:06 +0000
Message-ID: <403308.rc2070771280@nixpkgs.nixlore.dev>
In-Reply-To: <403308.rc2070754449@nixpkgs.nixlore.dev>
References: <403308@nixpkgs.nixlore.dev> <403308.rc2070754449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403308#discussion_r2070771280
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -27,11 +30,20 @@ buildDotnetModule {
> [...]
> +    hash = "sha256-Uj0EnnsA+QHq5KHF2B93OG8rwxYrV6sEgMTbd43ttCA=";
> +    postPatch = ''
> +      # remove Rnwood.Smtp4dev/ClientApp/ so we can use this patch
> +      cp ${./smtp4dev-npm-packages.patch} smtp4dev-npm-packages.patch
> +      sed -i 's|Rnwood.Smtp4dev/ClientApp/||g' smtp4dev-npm-packages.patch
> +      patch -p1 < smtp4dev-npm-packages.patch
> +      rm smtp4dev-npm-packages.patch
> +    '';

My idea was to pass `src` directly to `fetchNpmDeps` instead of only the client folder, so the patch can be applied the same way it is in the main derivation.
