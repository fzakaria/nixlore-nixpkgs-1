From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{pxml,cadquery,globre,cryptacular,pathlib}, cq-editor: remove
Date: Mon, 13 May 2024 08:20:06 +0000
Message-ID: <311201.rc1598063818@nixpkgs.nixlore.dev>
In-Reply-To: <311201.patch.1f8267e2b429@nixpkgs.nixlore.dev>
References: <311201@nixpkgs.nixlore.dev> <311201.patch.1f8267e2b429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311201#discussion_r1598063818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscss/default.nix b/pkgs/development/python-modules/pyscss/default.nix
> @@ -21,8 +19,8 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> -  propagatedBuildInputs = [ six ]
> -    ++ lib.optionals (pythonOlder "3.4") [ enum34 pathlib ];
> +  disabled = pythonOlder "3.4";

We don't have any supported version <3.9, so disabled can be dropped in all those cases.
