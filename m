From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.3.11 -> 2.4.0
Date: Sun, 07 Jan 2024 00:58:29 +0000
Message-ID: <277383.rc1443882174@nixpkgs.nixlore.dev>
In-Reply-To: <277383.patch.51c0a89b26be@nixpkgs.nixlore.dev>
References: <277383@nixpkgs.nixlore.dev> <277383.patch.51c0a89b26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277383#discussion_r1443882174
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/2.x.nix b/pkgs/development/compilers/sbcl/2.x.nix
> @@ -80,8 +81,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ texinfo ];
>    buildInputs = lib.optionals coreCompression [ zstd ];
>  
> -  # There are no patches necessary for the currently enabled versions, but this
> -  # code is left in place for the next potential patch.
> +  patches = lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin" && version == "2.4.0") [

Does it need to be conditional on the platform? Sure, it change Darwin-only code, but it won't break anything for Linux and the condition would be simpler.
