From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Wed, 01 May 2024 11:54:40 +0000
Message-ID: <279260.rc1586227622@nixpkgs.nixlore.dev>
In-Reply-To: <279260.patch.1ee25e4d1322@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev> <279260.patch.1ee25e4d1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#discussion_r1586227622
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -40,7 +40,7 @@ rec {
>  
>    wrapAppImage = args@{
>      src,
> -    extraPkgs,
> +    extraPkgs ? pkgs: [],

Nit: Could you split this into a separate commit? It doesn't belong with the others.
