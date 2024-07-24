From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: fix binaries not being able to find libstdc++
Date: Wed, 24 Jul 2024 14:45:33 +0000
Message-ID: <329033.rc1689954233@nixpkgs.nixlore.dev>
In-Reply-To: <329033.rc1689904234@nixpkgs.nixlore.dev>
References: <329033@nixpkgs.nixlore.dev> <329033.rc1689904234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329033#discussion_r1689954233
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -32,6 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>        runHook preInstall
>  
> +      # If we don’t turn this off, then you won’t be able to run binaries that
> +      # are installed by vcpkg.
> +      find triplets -name '*linux*.cmake' -exec bash -c 'echo "set(X_VCPKG_RPATH_KEEP_SYSTEM_PATHS ON)" >> "$1"' -- {} \;

> I don't have a strong opinion about that, but I would prefer if we stay explicit about which triplet we patch, and list them one by one. What do you think @h7x4?

I don't really mind as long as the find expression is accurate enough to be stable when upgrading the package. Listing out 21 copies seems a bit extreme.

If anything it would be nice if it would be reusable for triplets from external sources, but that goes for the compiler name patches as well. I think we should accept this change as it is now, and rather plan for better supporting manifest builds and external sources later. It's a good improvement compared to the current state.

> Is it possible to move it to the `postPatch`

This sounds good
