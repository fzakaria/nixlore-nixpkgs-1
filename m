From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 04 Apr 2025 17:37:50 +0000
Message-ID: <380005.rc2029207954@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc2029193134@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc2029193134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r2029207954
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/1.nix b/pkgs/development/python-modules/sentry-sdk/1.nix
> @@ -116,7 +116,7 @@ buildPythonPackage rec {
>        # upgrade dependencies, so don't bother testing them.
>        "tests/integrations/"
>      ]
> -    ++ lib.optionals (stdenv.buildPlatform != "x86_64-linux") [
> +    ++ lib.optionals (stdenv.buildPlatform.system != "x86_64-linux") [
>        # test crashes on aarch64
>        "tests/test_transport.py"

This was introduced in https://github.com/NixOS/nixpkgs/pull/169414, which does not really shine more light on it. It seems that only x86_64-linux and aarch64-linux were tested.
