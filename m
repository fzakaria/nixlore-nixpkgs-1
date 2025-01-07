From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucspi-tcp: use debian's 0.88-11 patch set
Date: Tue, 07 Jan 2025 12:23:49 +0000
Message-ID: <371768.rc1905378921@nixpkgs.nixlore.dev>
In-Reply-To: <371768.patch.68eab267d2e9@nixpkgs.nixlore.dev>
References: <371768@nixpkgs.nixlore.dev> <371768.patch.68eab267d2e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371768#discussion_r1905378921
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucspi-tcp/package.nix b/pkgs/by-name/uc/ucspi-tcp/package.nix
> @@ -13,21 +14,22 @@ stdenv.mkDerivation rec {
> [...]
> -      url = "http://ftp.de.debian.org/debian/pool/main/u/ucspi-tcp/ucspi-tcp_0.88-3.diff.gz";
> -      sha256 = "0mzmhz8hjkrs0khmkzs5i0s1kgmgaqz07h493bd5jj5fm5njxln6";
> -    })
>      ./remove-setuid.patch
>    ];
>  
> -  # Apply Debian patches
> +  debian = builtins.fetchTarball {

this needs to use pkgs.fetchzip
