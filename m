From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: 1.0.1 -> 1.0.2
Date: Sat, 16 Dec 2023 17:02:14 +0000
Message-ID: <273966.rc1428862095@nixpkgs.nixlore.dev>
In-Reply-To: <273966.rc1428860503@nixpkgs.nixlore.dev>
References: <273966@nixpkgs.nixlore.dev> <273966.rc1428860503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273966#discussion_r1428862095
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -43,14 +39,15 @@ stdenv.mkDerivation (finalAttrs: {
>      sed -i "s/noinst_PROGRAMS +\?=/bin_PROGRAMS +=/g" tools/Makefile.am
>    '';
>  
> -  configureFlags = lib.optionals enableValgrindCheck [
> +  configureFlags = [
> +    (lib.enableFeature true "man")
> +  ] ++ lib.optionals enableValgrindCheck [
>      (lib.enableFeature true "valgrind-test")

Nice catch, will make this change
