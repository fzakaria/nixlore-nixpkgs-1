From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Fri, 17 Jan 2025 20:27:00 +0000
Message-ID: <365854.rc1920703549@nixpkgs.nixlore.dev>
In-Reply-To: <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1920703549
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "--with-fuse=fuse3"
>    ] ++ lib.optional (!withX) "--without-x";
>  
> +  NIX_LDFLAGS = "-L${pam}/lib -lpam";

Is this needed? pam is in the build inputs and configure should pick it up
