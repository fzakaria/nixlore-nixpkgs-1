From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 10:51:49 +0000
Message-ID: <333125.rc1709210532@nixpkgs.nixlore.dev>
In-Reply-To: <333125.patch.85042a6ba210@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.patch.85042a6ba210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1709210532
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -44,7 +44,8 @@ let
>  
>      patches = [
>        (fetchpatch {
> -        url = "https://github.com/lldap/lldap/pull/947.patch";
> +        ## https://github.com/lldap/lldap/pull/947
> +        url = "https://github.com/lldap/lldap/compare/6aa9303339ac1793b4be9ae01c56a6369a5d77f0...620939be9c8c32f8ace4519cc49a7ac07d88fe87.patch";

This is also not a safe URL to use — if I have to e.g. rebase the PR, that commit will get deleted when GitHub GCs.
