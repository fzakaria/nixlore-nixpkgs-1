From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeclarity: fix Darwin build
Date: Tue, 07 May 2024 16:47:23 +0000
Message-ID: <308153.rc1592791901@nixpkgs.nixlore.dev>
In-Reply-To: <308153.patch.043b2eb6ef63@nixpkgs.nixlore.dev>
References: <308153@nixpkgs.nixlore.dev> <308153.patch.043b2eb6ef63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308153#discussion_r1592791901
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kubeclarity/default.nix b/pkgs/tools/security/kubeclarity/default.nix
> @@ -17,19 +18,23 @@ buildGoModule rec {
> [...]
> +  proxyVendor = true;
>  
>    nativeBuildInputs = [
>      pkg-config
>    ];
>  
> -  buildInputs = [
> +  buildInputs = [] ++ (lib.optionals stdenv.isLinux [

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [
```

When condition is false, it returns a blank list.

```
nix-repl> lib.optionals false [ 1 ]
[ ]
```
