From: "ijaketak" <ijaketak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hglib: 2.6.2 -> 2.6.2-unstable-2024-06-17
Date: Tue, 09 Jul 2024 14:59:48 +0000
Message-ID: <325681.rc1670685680@nixpkgs.nixlore.dev>
In-Reply-To: <325681.rc1670385251@nixpkgs.nixlore.dev>
References: <325681@nixpkgs.nixlore.dev> <325681.rc1670385251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325681#discussion_r1670685680
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
> @@ -1,24 +1,28 @@
> [...]
>    mercurial,
> -  nose,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-hglib";
> -  version = "2.6.2";
> +  version = "2.6.2+nixpkgs.1";

Naive application of your suggestion causes:
```
setuptools.extern.packaging.version.InvalidVersion: Invalid version: '2.6.2-unstable-2024-06-17'
```

`setuptools` requires a valid version which `setup.py` can detect.
`.hg_archival.txt` or somewhere should include the valid version string `2.6.2+nixpkgs.1`, but it is different from a version placed in derivation. Is it ok?
