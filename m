From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {copier,corallium,ctt}: make copier a package, add ctt and dependencies
Date: Wed, 13 Mar 2024 07:35:05 +0000
Message-ID: <295245.rc1522672019@nixpkgs.nixlore.dev>
In-Reply-To: <295245.rc1522366831@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev> <295245.rc1522366831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245#discussion_r1522672019
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
> @@ -1,6 +1,6 @@
>  { lib, git, python3, fetchFromGitHub }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonPackage rec {

On one hand, it's a dependency of copier-template-tester, so I need it as a package and not as an app.

On the other hand, Copier itself is advertised as "A library and CLI app for rendering project templates." (it's the 1st sentence in upstream readme). By packaging it as an app, we don't allow (or at least, we complicate) its library usage.
