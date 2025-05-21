From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.google-drive-ocamlfuse: fix checks
Date: Wed, 21 May 2025 11:37:47 +0000
Message-ID: <408639.rc2100058008@nixpkgs.nixlore.dev>
In-Reply-To: <408639.rc2099128474@nixpkgs.nixlore.dev>
References: <408639@nixpkgs.nixlore.dev> <408639.rc2099128474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408639#discussion_r2100058008
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
> @@ -22,7 +22,7 @@ buildDunePackage rec {
>      hash = "sha256-AWr1tcium70rXFKMTv6xcWxndOJua3UXG8Q04TN1Siw=";
>    };
>  
> -  doCheck = lib.versionOlder ocaml.version "5.0";
> +  doCheck = lib.versionAtLeast ocaml.version "5";

There are a few versions of OCaml available in `nixpkgs` from 4.0 to 5.3.
