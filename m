From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 16:47:08 +0000
Message-ID: <365854.rc1888869026@nixpkgs.nixlore.dev>
In-Reply-To: <365854.rc1888809184@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.rc1888809184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1888869026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Create symblink for libpam.so.0
> +    mkdir -p $out/lib
> +    ln -s ${pam}/lib/libpam.so.0 $out/lib/libpam.so.0
> +

We definitely need to add a comment here what is going on. Just hoping people in the future by accident find the issue again is not enough.
