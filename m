From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Thu, 12 Jun 2025 22:28:50 +0000
Message-ID: <416213.rc2143757823@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143636855@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143636855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2143757823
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

Unfortunately not. `-p` changes the way positional arguments are handled, similar to what the `-f=file` flag does to installables for `nix` commands.

Here's the pytest documentation: https://docs.pytest.org/en/stable/how-to/usage.html#early-loading-plugins
