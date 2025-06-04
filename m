From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: 2.40.2 -> 2.40.3
Date: Wed, 04 Jun 2025 23:08:11 +0000
Message-ID: <414044.rc2127574992@nixpkgs.nixlore.dev>
In-Reply-To: <414044.patch.3bc86d4ee0e7@nixpkgs.nixlore.dev>
References: <414044@nixpkgs.nixlore.dev> <414044.patch.3bc86d4ee0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414044#discussion_r2127574992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -85,6 +86,12 @@ buildPythonPackage rec {
>      "--deselect=tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
>    ];
>  
> +  disabledTestPaths = [
> +    "samples/"
> +    "system_tests/" # requires downloaded cloud SDK
> +    "tests_async/transport/test_aiohttp_requests.py" # requires running event loop

What's the error message?
