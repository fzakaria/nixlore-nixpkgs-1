From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 10:07:37 +0000
Message-ID: <295557.rc1522917781@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1522900357@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1522900357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1522917781
X-GitHub-Login: ghost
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

maybe!
is the unpacked nar archive writable? i thought that it would be readonly and there are a few minor fixups that take place.
- updating the library name for dylibs
- adding scripts for egrep, fgrep, etc that want a correct path in the shebang

it looks like @stephank was able to write to the archive. thanks for the link, i will try. probably save 1-2MB and a few lines of code and is also slicker.
