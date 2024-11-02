From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix darwin builds by adding libutil dependency
Date: Sat, 02 Nov 2024 13:32:31 +0000
Message-ID: <352912.rc1826569991@nixpkgs.nixlore.dev>
In-Reply-To: <352912.rc1826444781@nixpkgs.nixlore.dev>
References: <352912@nixpkgs.nixlore.dev> <352912.rc1826444781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352912#discussion_r1826569991
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>    '';
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ ncurses ];
> +  buildInputs = [ ncurses ] ++ lib.optional stdenv.isDarwin [ darwin.libutilHeaders ];

You are right, I mixed up the two. Looks like `libutilHeaders` is just a compatibility alias: https://github.com/NixOS/nixpkgs/commit/6c6b7b0cc018ee0a6cf44d572f0a2b26c4b4a171#diff-3a42b6a0e18465380f92bfca2e33c869d7fcc7e96fec8c0ecf768e05fdeae210

I updated my PR with `darwin.libutil` everywhere.
