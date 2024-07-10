From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: simplify `mkPackage` helper
Date: Wed, 10 Jul 2024 14:58:48 +0000
Message-ID: <326138.rc1672456604@nixpkgs.nixlore.dev>
In-Reply-To: <326138.rc1672450016@nixpkgs.nixlore.dev>
References: <326138@nixpkgs.nixlore.dev> <326138.rc1672450016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326138#discussion_r1672456604
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -38,17 +38,10 @@ let
>        version ? null,
>      }@args:
>      let
> -      args' = {

Have you tested this change? When I was working on the PR which implements this, I got an eval failure about attributes not being set. Adding this line fixed it.
