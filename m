From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 15:21:41 +0000
Message-ID: <399040.rc2050765991@nixpkgs.nixlore.dev>
In-Reply-To: <399040.patch.84b5f48c2b66@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.patch.84b5f48c2b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2050765991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -24,17 +21,6 @@ stdenv.mkDerivation {
>      hash = "sha256-GXea4+OIFyAhTqmDh2q+ewTUqI92ikOsa2s83UH2r58=";
>    };
>  
> -  postPatch =
> -    lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace src/linker.cpp \
> -          --replace-fail '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk' ${MacOSX-SDK}
> -    ''

Here’s the relevant piece of code: https://github.com/odin-lang/Odin/blob/4374685007fbf0398edfc8c94c39a8470572d9d0/src/linker.cpp#L772-L782.

This patching does currently have an effect; it replaces the `/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk` reference (problematic for building packages in Nix from a purity perspective) with an inert stub. However, the mentions of `/usr/local`, `/opt/homebrew`, and `/opt/local` seem comparably problematic. I suppose it is okay to leave the former unpatched since the latter already create impurities and the only Odin package we have in tree is `ols`, but I would personally be tempted to patch those lines out entirely.
