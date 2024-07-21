From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdb + deps: fix build on FreeBSD
Date: Sun, 21 Jul 2024 10:14:22 +0000
Message-ID: <328782.rc1685702773@nixpkgs.nixlore.dev>
In-Reply-To: <328782.patch.beb34f1b9604@nixpkgs.nixlore.dev>
References: <328782@nixpkgs.nixlore.dev> <328782.patch.beb34f1b9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328782#discussion_r1685702773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Plus;
>  
>      # GDB upstream does not support ARM darwin
> -    platforms = with platforms; linux ++ cygwin ++ ["x86_64-darwin"];
> +    platforms = with platforms; linux ++ cygwin ++ ["x86_64-darwin"] ++ freebsd;

nit: I would swap Darwin and freebsd
