From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: Add darwin support
Date: Tue, 07 May 2024 22:15:50 +0000
Message-ID: <308204.rc1593163741@nixpkgs.nixlore.dev>
In-Reply-To: <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev> <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204#discussion_r1593163741
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
> @@ -0,0 +1,4 @@
> +{ targetPlatform, callPackage }:
> +  if targetPlatform.isDarwin
> +  then callPackage ./parsec-bin-darwin.nix { }
> +  else callPackage ./parsec-bin-linux.nix { }

I believe using `callPackage` in this way breaks the nixpkgs override mechanisms..? Just leaving it as one file/derivation with a `src = if stdenv.isDarwin then x else y;` (and `version`) should be fine, though a better approach might be to explicitly define two separate top-level attrs and just `parsec-bin = if isDarwin then parsec-bin_darwin else parsec-bin_linux;` in all-packages
