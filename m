From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Wed, 05 Feb 2025 15:03:45 +0000
Message-ID: <379406.rc1943113493@nixpkgs.nixlore.dev>
In-Reply-To: <379406.rc1942980068@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.rc1942980068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1943113493
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch b/pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch
> @@ -0,0 +1,23 @@
> [...]
> ++++ b/config/BuildSystem/config/packages/petsc4py.py
> +@@ -37,7 +37,8 @@ class Configure(config.package.Package):
> + 
> +   def Install(self):
> +     import os
> +-    installLibPath = os.path.join(self.installDir, 'lib')
> ++    from sys import version_info
> ++    installLibPath = os.path.join(self.installDir, 'lib', f"python{version_info.major}.{version_info.minor}" ,'site-packages')

This is only a nixpkgs related patch. I will try the more nix way to replace the installdir.
