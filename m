From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Sun, 15 Jun 2025 20:24:26 +0000
Message-ID: <416213.rc2148817175@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143636855@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143636855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2148817175
X-GitHub-Login: ShamrockLee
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

> I confused `-p` with another flag that behaves the way I described.

Now I recalled the flag that behaves this way.

It's `--pyargs`

https://github.com/pytest-dev/pytest/blob/336cb917f7175ccc5a699f81b58f3587c5a7dcca/src/_pytest/main.py#L116-L120
