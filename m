From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Wed, 27 Nov 2024 17:20:30 +0000
Message-ID: <349284.rc1861026300@nixpkgs.nixlore.dev>
In-Reply-To: <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev> <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#discussion_r1861026300
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
> @@ -52,6 +58,15 @@ stdenv.mkDerivation rec {
>      libarchive
>    ];
>  
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/src/third-party/prqlc-c/Cargo.lock";

I'm pretty sure this is IFD. Use the new `rustPlatform.fetchCargoVendor` instead if there are git deps.
