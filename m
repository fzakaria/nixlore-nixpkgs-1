From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add updateScript
Date: Thu, 04 Jul 2024 12:54:10 +0000
Message-ID: <324401.rc1665672878@nixpkgs.nixlore.dev>
In-Reply-To: <324401.rc1664866850@nixpkgs.nixlore.dev>
References: <324401@nixpkgs.nixlore.dev> <324401.rc1664866850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324401#discussion_r1665672878
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -76,6 +81,32 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      new_version="$'' + ''{new_version#v}"
> +      popd
> +      update-source-version \
> +          "$UPDATE_NIX_ATTR_PATH" \
> +          "$new_version"
> +      cp "$tmpdir/Cargo.lock" ./pkgs/by-name/ni/niri/Cargo.lock
> +    '';
> +  });

> It normally does. Try setting a lower version and replacing random bits in the hash and Cargo.lock to see if the update script fixes them.

If it does, that's undocumented behaviour:

> update buildRustPackage's cargoHash/cargoSha256 and cargoSetupHook's cargoDeps

EDIT: Can confirm that it updates the `Cargo.lock` file. Submitting PR to document that behaviour.
