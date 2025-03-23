From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: disable openssl module to fix build
Date: Sun, 23 Mar 2025 04:48:22 +0000
Message-ID: <392196.rc2009011196@nixpkgs.nixlore.dev>
In-Reply-To: <392196.patch.85f6d8fe5277@nixpkgs.nixlore.dev>
References: <392196@nixpkgs.nixlore.dev> <392196.patch.85f6d8fe5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392196#discussion_r2009011196
X-GitHub-Login: K900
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

This will still pull in openssl when `enablePython`?
