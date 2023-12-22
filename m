From: "pete3n" <pete3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Fri, 22 Dec 2023 23:31:58 +0000
Message-ID: <276038.rc1435391042@nixpkgs.nixlore.dev>
In-Reply-To: <276038.rc1435168983@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev> <276038.rc1435168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#discussion_r1435391042
X-GitHub-Login: pete3n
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

Sumitted an issue: https://github.com/NixOS/nixpkgs/issues/276165

That can be closed with either the provided git or possibly a revised version of this pull request. Obviously at your discretion. I just want to provide some workarounds to my cross-build issue.
