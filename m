From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Thu, 04 Jan 2024 00:15:02 +0000
Message-ID: <273663.rc1441131410@nixpkgs.nixlore.dev>
In-Reply-To: <273663.rc1436563333@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.rc1436563333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1441131410
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -77,29 +81,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ${lib.optionalString stdenv.isDarwin ''
> -      ln -s {'${harfbuzz.out}',"$out"}/lib/libharfbuzz.dylib
> -      ln -s {'${harfbuzz.out}',"$out"}/lib/libharfbuzz.0.dylib
> -    ''}
> -  '';
> +  #postFixup = lib.optionalString withIcu ''
> +  #  rm "$out"/lib/libharfbuzz.* "$dev/lib/pkgconfig/harfbuzz.pc"
> +  #  ln -s {'${harfbuzz.dev}',"$dev"}/lib/pkgconfig/harfbuzz.pc

Applied your recommend change.
