From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 01 Dec 2024 21:11:35 +0000
Message-ID: <314845.rc1865016998@nixpkgs.nixlore.dev>
In-Reply-To: <314845.rc1865013803@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev> <314845.rc1865013803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#discussion_r1865016998
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
> @@ -1,9 +1,12 @@
> [...]
> +{ lib, stdenv, busybox, musl }:
>  
>  # Minimal shell for use as basic /bin/sh in sandbox builds
>  busybox.override {
>    enableStatic = true;
>    enableMinimal = true;
> +
> +  useMusl = stdenv.hostPlatform.isGnu && lib.meta.availableOn stdenv.hostPlatform musl;

Ah right, it's been a while :) Thanks!
