From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: fix cross / strictDeps build
Date: Mon, 06 Jan 2025 08:54:14 +0000
Message-ID: <370256.rc1903865648@nixpkgs.nixlore.dev>
In-Reply-To: <370256.rc1903358543@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev> <370256.rc1903358543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256#discussion_r1903865648
X-GitHub-Login: FliegendeWurst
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

> So if the fastjet-config is tied to the fastjet it comes with then we have a more general problem.

I solved that by making `fastjet-config` of cross packages executable on the build platform, as many other packages do.

I fixed all fltk-config paths where applicable. Using the wrong fltk-config only results in linker warnings about incompatbile libraries (for x64 -> aarch64). It still finds the correct one in buildInputs.
