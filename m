From: "pete3n" <pete3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Fri, 22 Dec 2023 20:03:47 +0000
Message-ID: <276038.rc1435321721@nixpkgs.nixlore.dev>
In-Reply-To: <276038.rc1435168983@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev> <276038.rc1435168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#discussion_r1435321721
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

I just want to clarify: Are you saying this breaks most builds or that this fixes most builds? Native builds are currently fine for the existing package on both aarch64 and x86_64 (probably most builds). Cross builds are currently broken (specifically x86_64 -> aarch64, but probably all cross-builds), which is what my pull request addresses.
