From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 07:21:26 +0000
Message-ID: <315176.rc1616723370@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616639364@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616639364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616723370
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libedit.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libedit.nix
> @@ -0,0 +1,7 @@
> +{ mkDerivation, libncurses-tinfo }:
> +mkDerivation {
> +  path = "lib/libedit";

Yes. Various packages depend on filecomplete.h, which is not provided by the standard libedit. It _is_ provided by netbsd.libedit, but I would rather not mix freebsd and netbsd libs.
