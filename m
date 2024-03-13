From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 09:57:05 +0000
Message-ID: <295557.rc1522900357@nixpkgs.nixlore.dev>
In-Reply-To: <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1522900357
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -221,26 +265,36 @@ rec {
> [...]
>    bootstrapFiles = {
> -    tools = "${build}/pack";
> +    bash = "${build}/on-server/bash";
> +    cpio = "${build}/on-server/cpio";
> +    mkdir = "${build}/on-server/mkdir";
> +    xz = "${build}/on-server/xz";
> +    tarball = "${build}/on-server/bootstrap-tools.cpio.xz";
>    };

Does it go against the spirit of #202347 and the unmerged https://github.com/stephank/nixpkgs/commit/7be022c2f9e9a68c07cefb803612393d7b6849db, of providing a single file in the next bootstrap files bump?
