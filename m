From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stork: fix build
Date: Sat, 03 May 2025 02:50:42 +0000
Message-ID: <403466.rc2072295749@nixpkgs.nixlore.dev>
In-Reply-To: <403466.rc2072295391@nixpkgs.nixlore.dev>
References: <403466@nixpkgs.nixlore.dev> <403466.rc2072295391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403466#discussion_r2072295749
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stork/default.nix b/pkgs/applications/misc/stork/default.nix
> @@ -6,21 +6,26 @@
> [...]
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-nN2aNNBq2YDOY9H9682hvwrlI5WTg7s1EPi68UuBTBM=";
> +  patches = [ ./update-wasm-bindgen.patch ];
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src patches;
> +    hash = "sha256-d6PLrs/n9riQ9oQTWn+6Ec1E5JhJZ7akDg8/UB21GzI=";
> +  };

(And in other packages (not `rustPlatform.buildRustPackage`) please also inherit `pname` and `version` so hashes won't be forgot when updating the package)
