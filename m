From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Sat, 19 Apr 2025 00:07:41 +0000
Message-ID: <399040.rc2051267795@nixpkgs.nixlore.dev>
In-Reply-To: <399040.patch.84b5f48c2b66@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.patch.84b5f48c2b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2051267795
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -24,16 +21,12 @@ stdenv.mkDerivation {
> [...]
> -          --replace-fail '-framework System' '-lSystem'
> -      patchShebangs build_odin.sh
> -    '';
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace src/linker.cpp \
> +        --replace-fail '-Wl,-syslibroot /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk -L/usr/local/lib ' "" \
> +        --replace-fail '-L/opt/homebrew/lib ' "" \
> +        --replace-fail '-L/opt/local/lib ' ""

nit: I would prefer a proper `.patch` that removes these lines entirely, to not have pointless runtime checks left in and to catch it at build time if they think of even more system paths to add.
