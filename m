From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimlsp: compile against Nim 2.0.x instead of Nim 1.6.x
Date: Thu, 06 Jun 2024 05:00:25 +0000
Message-ID: <317108.rc1628776883@nixpkgs.nixlore.dev>
In-Reply-To: <317108.patch.9b96207fa87f@nixpkgs.nixlore.dev>
References: <317108@nixpkgs.nixlore.dev> <317108.patch.9b96207fa87f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317108#discussion_r1628776883
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix
> @@ -1,10 +1,10 @@
> [...]
> +{ lib, buildNimPackage, fetchFromGitHub, srcOnly, nim-unwrapped-2 }:
>  
>  buildNimPackage (finalAttrs: {
>    pname = "nimlsp";
>    version = "0.4.6";
>  
> -  requiredNimVersion = 1;
> +  requiredNimVersion = 2;

You can remove this entirely since the default is 2: https://github.com/NixOS/nixpkgs/blob/5b321ac6b3acbfa5c8458ee3701db18d530f3a17/pkgs/development/compilers/nim/build-nim-package.nix#L8
