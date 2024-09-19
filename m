From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd: Fix obscure c++98 interaction used by gbenchmark
Date: Thu, 19 Sep 2024 06:03:53 +0000
Message-ID: <335454.rc1766208144@nixpkgs.nixlore.dev>
In-Reply-To: <335454.rc1766205084@nixpkgs.nixlore.dev>
References: <335454@nixpkgs.nixlore.dev> <335454.rc1766205084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335454#discussion_r1766208144
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/sys-cdefs-static-assert.patch
> @@ -0,0 +1,41 @@
> +From 22cdafe197ac960c5ce839ef6ec699b59f4b0080 Mon Sep 17 00:00:00 2001

The entire patches directory is scanned and patches (or hunks thereof!) are automatically included based on their relevance to the files that are included in a given derivation. It's like we're always patching the entire tree, but we don't mass rebuild any time any patch changes.

References: [1](https://github.com/NixOS/nixpkgs/blob/7f3288978b0b4fa765b027903ed2adf6212d946b/pkgs/os-specific/bsd/freebsd/default.nix#L49) [2](https://github.com/NixOS/nixpkgs/blob/7f3288978b0b4fa765b027903ed2adf6212d946b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix#L116-L121) [3](https://github.com/NixOS/nixpkgs/blob/7f3288978b0b4fa765b027903ed2adf6212d946b/pkgs/os-specific/bsd/freebsd/lib/default.nix#L67)
