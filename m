From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.guestfs: mark broken on python 3.13
Date: Thu, 27 Feb 2025 12:04:54 +0000
Message-ID: <385533.rc1973448280@nixpkgs.nixlore.dev>
In-Reply-To: <385533@nixpkgs.nixlore.dev>
References: <385533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385533#discussion_r1973448280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
> @@ -23,13 +24,15 @@ buildPythonPackage rec {
>  
>    # no tests
>    doCheck = false;
> -  pythonImportsCheck = [ "guestfs" ];
> +  pythonImportsCheck = !pythonAtLeast "3.13" [ "guestfs" ];

```suggestion
  pythonImportsCheck = [ "guestfs" ];
```
we don't need that if it is marked broken. Also pythonOlder exists
