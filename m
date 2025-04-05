From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 05 Apr 2025 19:28:31 +0000
Message-ID: <380005.rc2029952342@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc2029193134@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc2029193134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r2029952342
X-GitHub-Login: MattSturgeon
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

I've changed it to use `buildPlatform.isAarch64` in my last rebase.
