From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Tue, 02 Apr 2024 08:41:44 +0000
Message-ID: <299250.rc1547415327@nixpkgs.nixlore.dev>
In-Reply-To: <299250.rc1541268003@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev> <299250.rc1541268003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#discussion_r1547415327
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
> @@ -67,8 +67,9 @@ in {
>      zlib
>    ] ++ lib.optionals stdenv.buildPlatform.isLinux [
>      autoPatchelfHook
> -    elfutils
>      glibc
> +  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [

This one is a native build input, so it should be

```suggestion
  ] ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform elfutils) [
```
