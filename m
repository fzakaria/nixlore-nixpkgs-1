From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 10:11:13 +0000
Message-ID: <295557.rc1522927051@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1522900357@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1522900357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1522927051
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

I guess so after `cp -R $tools $out && chmod -R u+w $out` in the commit.
