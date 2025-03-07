From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: init at 9.1.0
Date: Fri, 07 Mar 2025 03:38:46 +0000
Message-ID: <386883.rc1984400725@nixpkgs.nixlore.dev>
In-Reply-To: <386883@nixpkgs.nixlore.dev>
References: <386883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386883#discussion_r1984400725
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superlu_dist/rowperm_default_NOROWPERM_not_MC64.patch b/pkgs/by-name/su/superlu_dist/rowperm_default_NOROWPERM_not_MC64.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- superlu-dist.orig/SRC/prec-independent/util.c	2022-07-06 09:48:56.508263398 +0200
> ++++ superlu-dist/SRC/prec-independent/util.c	2022-07-06 09:48:56.500263318 +0200
> +@@ -210,7 +210,7 @@
> + #else
> +     options->ColPerm = MMD_AT_PLUS_A;
> + #endif
> +-    options->RowPerm = LargeDiag_MC64;
> ++    options->RowPerm = NOROWPERM;

Use `substituteInPlace` as it's only a single line.
