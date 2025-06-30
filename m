From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Mon, 30 Jun 2025 04:25:13 +0000
Message-ID: <420855.rc2174189432@nixpkgs.nixlore.dev>
In-Reply-To: <420855.rc2174182450@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev> <420855.rc2174182450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#discussion_r2174189432
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
> @@ -19,10 +19,6 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace Makefile --replace "/bin/rm" "rm"
> -  '';
> -
>    nativeBuildInputs = [ xxd ];
>  
>    buildInputs = [ zlib ];

Attempting to set these in `makeFlags` produced make syntax errors that I could not immediately debug.
See https://github.com/arcadio/nixpkgs/pull/1 and https://github.com/NixOS/nixpkgs/pull/421164 instead of applying this change separately.
