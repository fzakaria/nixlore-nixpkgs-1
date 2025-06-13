From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Fri, 13 Jun 2025 06:25:43 +0000
Message-ID: <416213.rc2144293895@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143636855@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143636855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2144293895
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mpi/default.nix b/pkgs/development/python-modules/pytest-mpi/default.nix
> @@ -41,7 +41,7 @@ buildPythonPackage rec {
>    # Tests cause the Python interpreter to crash from some reason, a hard issue
>    # to debug. (TODO: discuss this with upstream)
>    doCheck = false;
> -  pytestFlagsArray = [
> +  pytestFlags = [
>      # https://github.com/aragilar/pytest-mpi/issues/4#issuecomment-634614337
>      "-p"
>      "pytester"

I can't read from the docs why `-ppytester` doesn't work but all the `-pno:...` do work?

If one doesn't work, should we be consistent and never use it?

I mean.. I see the benefit for all the `-W...` options to put them into a single string. But actually for all the others I read, which includes `-p` and the famous `-rfEs`, I think this makes things worse. So maybe *only* do this for `-W`?
