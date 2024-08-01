From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Thu, 01 Aug 2024 08:09:27 +0000
Message-ID: <327976.rc1699626731@nixpkgs.nixlore.dev>
In-Reply-To: <327976.patch.b65dfc316107@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.patch.b65dfc316107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1699626731
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
> @@ -39,11 +45,6 @@ buildPythonPackage rec {
> [...]
>    enableParallelBuilding = true;
>  
> -  pythonImportsCheck = [
> -    sip-module
> -    "sipconfig"
> -  ];
> -
>    doCheck = true;

shouldn't we add `unittestCheckHook` to `nativeCheckInputs`? (See
https://github.com/Python-SIP/sip/blob/main/test/utils/sip_test_case.py )
