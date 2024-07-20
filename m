From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 15:36:23 +0000
Message-ID: <328582.rc1685472487@nixpkgs.nixlore.dev>
In-Reply-To: <328582.rc1685355260@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.rc1685355260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685472487
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
> @@ -0,0 +1,13 @@
> +{
> +  unpack = import <nix/fetchurl.nix> {
> +    url = "http://192.168.122.1:8000/result/on-server/unpack.nar.xz";
> +    hash = "sha256-y6quCU9JKnKBdHDcUkdkM0ypWDT2cdSiqR1WqA+8ozE=";
> +    name = "boostrapUnpacked";

afaik refresh-tarballs.bash doesn't parse this file and just generates it. this attribute is totally unused outside of just generating the exact store path, which will just be referred to by a variable derived from this expression anyway.
