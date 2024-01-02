From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Tue, 02 Jan 2024 23:47:56 +0000
Message-ID: <273663.rc1439962816@nixpkgs.nixlore.dev>
In-Reply-To: <273663.rc1436563333@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.rc1436563333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1439962816
X-GitHub-Login: wegank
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

I don't think `harfbuzzFull` is broken on master. Probably just change `withIcu` to `(withIcu && !stdenv.hostPlatform.isMinGW)` here.
