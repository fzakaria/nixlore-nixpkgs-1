From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.4 -> 4.8.11
Date: Thu, 28 Mar 2024 00:08:57 +0000
Message-ID: <298393.rc1542169076@nixpkgs.nixlore.dev>
In-Reply-To: <298393.patch.4c946aea09f0@nixpkgs.nixlore.dev>
References: <298393@nixpkgs.nixlore.dev> <298393.patch.4c946aea09f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298393#discussion_r1542169076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -20,24 +21,29 @@
> [...]
>      inherit src;
>      name = "${pname}-${version}";
> -    hash = "sha256-HisWvJgx15OfYoMzzqYm1JyY1/jmGXBSZZmuNaKTDjI=";
> +    hash = "sha256-MY6KrXmFAlL3RK7BFNQrte4XiNdLisSkVh035MfTy+A=";
>    };
>  
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    export MACOSX_DEPLOYMENT_TARGET=10.14

Can we get this version from some darwin package or so?
