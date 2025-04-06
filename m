From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Sun, 06 Apr 2025 14:38:48 +0000
Message-ID: <387337.rc2030170746@nixpkgs.nixlore.dev>
In-Reply-To: <387337.rc2029932151@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev> <387337.rc2029932151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#discussion_r2030170746
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -50,7 +50,7 @@ rustPlatform.buildRustPackage rec {
>  
>    # from https://github.com/NixOS/nixpkgs/blob/04e40bca2a68d7ca85f1c47f00598abb062a8b12/pkgs/by-name/ca/cargo-tauri/test-app.nix#L23-L26
>    postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
>        --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
>    '';

`cargoHash` if you remove the patch
```nix
  cargoHash = app-type-either "sha256-Blx64KyF0eTsNTqv9uDsXIbPyjhIb6POCZAYkjC9br0=" "sha256-oNbB2rkASGk8PO54t70ZukXcfJGrN5BxeMoQXZNCFVM=";
```
