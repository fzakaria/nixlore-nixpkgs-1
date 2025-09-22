From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pycxx: fix postInstall
Date: Mon, 22 Sep 2025 11:47:31 +0000
Message-ID: <406664.rc2367898997@nixpkgs.nixlore.dev>
In-Reply-To: <406664.patch.a2629e55ba74@nixpkgs.nixlore.dev>
References: <406664@nixpkgs.nixlore.dev> <406664.patch.a2629e55ba74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406664#discussion_r2367898997
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -17,6 +18,8 @@ buildPythonPackage rec {
>    version = "1.9.23";
>    pyproject = false;
>  
> +  disabled = pythonAtLeast "3.13";

@dotlambda, why was this disabled for Python 3.13 and above?

The release notes for `pysvn` ([ref](https://pysvn.sourceforge.io/)) say that v1.9.23 supports Python 3.13:
> ## Latest Version
> PySVN 1.9.23 supporting Subversion 1.14.4 and earlier.
> Changes:
> - Python 3.13 support
> - Build binary kits for Windows and macOS
> - No longer build svn 1.10 kits as subversion LTS is 1.14 now
