From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: simplify `mkPackage` helper
Date: Wed, 10 Jul 2024 14:55:31 +0000
Message-ID: <326138.rc1672450016@nixpkgs.nixlore.dev>
In-Reply-To: <326138.patch.46d30329ab7a@nixpkgs.nixlore.dev>
References: <326138@nixpkgs.nixlore.dev> <326138.patch.46d30329ab7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326138#discussion_r1672450016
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

This is necessary as some attributes in args may not be set in the versions with the way we defined it.
