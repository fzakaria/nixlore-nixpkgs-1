From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Fri, 22 Dec 2023 20:09:03 +0000
Message-ID: <276038.rc1435325813@nixpkgs.nixlore.dev>
In-Reply-To: <276038.rc1435168983@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev> <276038.rc1435168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#discussion_r1435325813
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/kismet/default.nix b/pkgs/applications/networking/sniffers/kismet/default.nix
> @@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
>        --replace "-m 4550" ""
>    '';
>  
> +  preConfigure = ''
> +    export PATH=${pkg-config}/bin/:$PATH

A proper fix is to replace all hardcoded references to `pkg-config` with `$PKG_CONFIG`, which points to the pkg-config binary (something like `aarch64-unknown-linux-gnu-pkg-config`) of the correct host/target platforms.
