From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 05:30:49 +0000
Message-ID: <365057.rc1928108186@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927985205@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927985205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928108186
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -49,7 +49,11 @@ buildPythonPackage rec {
> [...]
>        "test_import"
>      ]
> -    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
> +    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && pythonOlder "3.9") [
> +      # AssertionError: assert 'foo' in ['setup']
> +      "test_init_extension_module"
> +    ]
> +    ++ lib.optionals (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) [

I believe these errors can occur on x86_64-linux too which doesn't help.
