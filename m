From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Thu, 12 Jun 2025 22:16:26 +0000
Message-ID: <416213.rc2143746162@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143628413@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143628413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2143746162
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
> @@ -48,9 +48,8 @@ buildPythonPackage rec {
> [...]
>  
> -  pytestFlagsArray = [
> -    "-W"
> -    "ignore::DeprecationWarning"
> +  pytestFlags = [
> +    "-Wignore::DeprecationWarning"
>      # TypeError: object MagicMock can't be used in 'await' expression
>      "--deselect=tests/ut/backends/test_redis.py::TestRedisBackend::test_close"

Oh, yes. It can be done by `disabledTestPaths`. I'll drop this change.
