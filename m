From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Thu, 25 Jul 2024 18:40:53 +0000
Message-ID: <328582.rc1691970785@nixpkgs.nixlore.dev>
In-Reply-To: <328582.rc1685353254@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.rc1685353254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1691970785
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
> @@ -0,0 +1,13 @@
> +{
> +  unpack = import <nix/fetchurl.nix> {
> +    url = "http://192.168.122.1:8000/result/on-server/unpack.nar.xz";

Well, now it's blocking `nixpkgs-unstable` channel, because you added a blocker that can't even fetch, let alone build.
