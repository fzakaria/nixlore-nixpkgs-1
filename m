From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Fri, 17 Jan 2025 21:57:44 +0000
Message-ID: <365854.rc1920808966@nixpkgs.nixlore.dev>
In-Reply-To: <365854.rc1920703549@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.rc1920703549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1920808966
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "--with-fuse=fuse3"
>    ] ++ lib.optional (!withX) "--without-x";
>  
> +  NIX_LDFLAGS = "-L${pam}/lib -lpam";

For me is better than symlink
