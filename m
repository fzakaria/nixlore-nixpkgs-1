From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,git}: commonify patches
Date: Mon, 12 Aug 2024 20:11:53 +0000
Message-ID: <333521.rc1714314986@nixpkgs.nixlore.dev>
In-Reply-To: <333521.patch.77f6edfd5992@nixpkgs.nixlore.dev>
References: <333521@nixpkgs.nixlore.dev> <333521.patch.77f6edfd5992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333521#discussion_r1714314986
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -74,7 +74,98 @@ let
>        p:
>        builtins.path {
>          name = builtins.baseNameOf p;
> -        path = "${metadata.versionDir}/${p}";
> +        path =

This big nested conditional is not great — I think maybe it indicates that getVersionFile is not the right abstraction.  Maybe it'd be better to just have a list of patches for each major LLVM version?
