From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Sun, 15 Jun 2025 16:47:53 +0000
Message-ID: <416213.rc2148492973@nixpkgs.nixlore.dev>
In-Reply-To: <416213@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2148492973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
> @@ -48,8 +48,9 @@ buildPythonPackage rec {
>      redisTestHook
>    ] ++ lib.flatten (lib.attrValues optional-dependencies);
>  
> -  pytestFlags = [
> -    "-Wignore::DeprecationWarning"
> +  pytestFlagsArray = [
> +    "-W"
> +    "ignore::DeprecationWarning"

Seems like some of the reverts / fixes have landed in the `pecan: format` commit. So you might want to either squash the whole thing or fix the first two commits accordingly.
