From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 23:35:04 +0000
Message-ID: <370256.rc1903361665@nixpkgs.nixlore.dev>
In-Reply-To: <370256.rc1903358543@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev> <370256.rc1903358543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256#discussion_r1903361665
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastjet-contrib/package.nix b/pkgs/by-name/fa/fastjet-contrib/package.nix
> @@ -14,13 +14,19 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-2apGVg/f2FCC8gKlqc5kdo/gxZhmDwEyBqjJwX7NDzY=";
>    };
>  
> +  nativeBuildInputs = [
> +    fastjet # fastjet-config
> +  ];

if adding `pkg-config` to nativeBuildInputs and keeping `fastjet` only in buildInputs also works, then that's better, yeah (didn't try it).

i just want to make sure we _don't_ use the native `<library>-config` binaries, because they emit the _wrong_ c/ld flags (e.g. `-L /nix/store/...-native-fastjet/lib` -- not the cross compiled libraries): it's kind of a fluke that it even works, and i'm not actually sure it _does_ work for the weirder cross targets or for people using more niche stdenvs.
