From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: 1.0.1 -> 1.0.2
Date: Sat, 16 Dec 2023 16:55:17 +0000
Message-ID: <273966.rc1428860503@nixpkgs.nixlore.dev>
In-Reply-To: <273966.patch.752bce8328bd@nixpkgs.nixlore.dev>
References: <273966@nixpkgs.nixlore.dev> <273966.patch.752bce8328bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273966#discussion_r1428860503
X-GitHub-Login: SuperSandro2000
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

```suggestion
    (lib.enableFeature enableValgrindCheck "valgrind-test")
```
