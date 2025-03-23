From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: disable openssl module to fix build
Date: Sun, 23 Mar 2025 07:53:28 +0000
Message-ID: <392196.rc2009039904@nixpkgs.nixlore.dev>
In-Reply-To: <392196.rc2009011196@nixpkgs.nixlore.dev>
References: <392196@nixpkgs.nixlore.dev> <392196.rc2009011196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392196#discussion_r2009039904
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ecryptfs/default.nix b/pkgs/tools/security/ecryptfs/default.nix
> @@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  configureFlags = lib.optionals (!enablePython) [ "--disable-pywrap" ];
> +  configureFlags = lib.optionals (!enablePython) [ "--disable-pywrap --disable-openssl" ];

oops, true, fixed
