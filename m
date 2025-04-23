From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vengi-tools: fix build on darwin
Date: Wed, 23 Apr 2025 16:01:52 +0000
Message-ID: <399609.rc2056392902@nixpkgs.nixlore.dev>
In-Reply-To: <399609.patch.236a54dd8480@nixpkgs.nixlore.dev>
References: <399609@nixpkgs.nixlore.dev> <399609.patch.236a54dd8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399609#discussion_r2056392902
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -46,6 +43,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # Disable code signing on macOS
> +    substituteInPlace cmake/macros.cmake --replace-fail "codesign" "true"
> +    substituteInPlace cmake/system/apple.cmake --replace-fail "if(APPLE)" "if(false)"
> +
> +    # calls otool -L on /usr/lib/libSystem.B.dylib and fails because it doesn't exist
> +    substituteInPlace cmake/applebundle.cmake --replace-fail 'fixup_bundle("''${TARGET_BUNDLE_DIR}" "" "")' ""

This is a CMake bug we can hopefully fix for 25.11, but other packages are already working around it, so this seems fine.
