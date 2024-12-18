From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Wed, 18 Dec 2024 19:04:18 +0000
Message-ID: <365854.rc1890708313@nixpkgs.nixlore.dev>
In-Reply-To: <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1890708313
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Fix https://github.com/NixOS/nixpkgs/issues/365587
> +    mkdir -p $out/lib
> +    ln -s ${pam}/lib/libpam.so.0 $out/lib/libpam.so.0

I don't like including `libpam.so.0` in this package. An alternative might be to set the `rpath` explicitly. Alternatively maybe we need to patch the makefile or use `wrapProgram`?
