From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python 3.12.4 regression fixes
Date: Mon, 23 Sep 2024 20:25:34 +0000
Message-ID: <320020.rc1772033439@nixpkgs.nixlore.dev>
In-Reply-To: <320020.patch.8bcc42fc5907@nixpkgs.nixlore.dev>
References: <320020@nixpkgs.nixlore.dev> <320020.patch.8bcc42fc5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320020#discussion_r1772033439
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
> @@ -35,6 +36,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals (pythonAtLeast "3.12") [

This applies to 3.11.10, 3.10.15, 3.9.20, 3.8.20 too, https://pythoninsider.blogspot.com/2024/09/python-3130rc2-3126-31110-31015-3920.html

> [gh-67693](https://github.com/python/cpython/issues/67693): Fix [urllib.parse.urlunparse()](https://docs.python.org/3/library/urllib.parse.html#urllib.parse.urlunparse) and [urllib.parse.urlunsplit()](https://docs.python.org/3/library/urllib.parse.html#urllib.parse.urlunsplit) for URIs with path starting with multiple slashes and no authority. Fixes CVE-2015-2104.

also see https://github.com/gruns/furl/issues/176
