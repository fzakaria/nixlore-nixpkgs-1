From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Sun, 19 Jan 2025 16:36:55 +0000
Message-ID: <374771.rc1921590629@nixpkgs.nixlore.dev>
In-Reply-To: <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev> <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#discussion_r1921590629
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -63,11 +66,19 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    postFixup = lib.optionalString stdenv.targetPlatform.isElf ''
> -    patchelf $out/bin/.lact-wrapped --add-needed libvulkan.so --add-rpath ${
> -      lib.makeLibraryPath [ vulkan-loader ]

Please keep the logic this way; only adding needed for the .so name, not the exact path to the .so.

AFAIUI, this allows overriding the .so used using LD_LIBRARY_PATH.
