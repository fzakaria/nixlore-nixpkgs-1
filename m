From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mathutils: fix on python 3.13
Date: Thu, 20 Feb 2025 17:40:26 +0000
Message-ID: <383701.rc1964074983@nixpkgs.nixlore.dev>
In-Reply-To: <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
References: <383701@nixpkgs.nixlore.dev> <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383701#discussion_r1964074983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -2,16 +2,20 @@
> [...]
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "mathutils";
>    version = "3.3.0";
>    pyproject = true;
>  
> +  # error: implicit declaration of function ‘_PyLong_AsInt’; did you mean ‘PyLong_AsInt’? [-Wimplicit-function-declaration]

Is this caused by this hardening option? Does it work without it fine?
