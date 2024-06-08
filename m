From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 01:59:35 +0000
Message-ID: <317900.rc1631816938@nixpkgs.nixlore.dev>
In-Reply-To: <317900.rc1631107843@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.rc1631107843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1631816938
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -3,6 +3,10 @@
>  , patches
>  }:
> 
> +let
> +  pkgs = import <nixpkgs> {};

You just add `runCommand` as one of the inputs and then it will be available in scope.

But I definitely think you should try putting the `darwin` input into the `buildInputs` so the Makefile doesn't need patching at all, and also to avoid the IFD @NickCao mentioned.
