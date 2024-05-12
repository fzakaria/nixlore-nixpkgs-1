From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.http-parser: fix build
Date: Sun, 12 May 2024 19:42:58 +0000
Message-ID: <311123.rc1597702647@nixpkgs.nixlore.dev>
In-Reply-To: <311123.rc1597682533@nixpkgs.nixlore.dev>
References: <311123@nixpkgs.nixlore.dev> <311123.rc1597682533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311123#discussion_r1597702647
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-parser/default.nix b/pkgs/development/python-modules/http-parser/default.nix
> @@ -28,18 +29,19 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeCheckInputs = [
> -    pytestCheckHook
> -  ];
> +  # The imp module is deprecated since version 3.4, and was removed in 3.12
> +  # https://docs.python.org/3.11/library/imp.html
> +  # Fix from: https://github.com/benoitc/http-parser/pull/101/
> +  patches = [ ./imp-importlib.diff ];

Oh! did not knew that. Thanks
