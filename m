From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cassandra-driver: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 16:56:32 +0000
Message-ID: <330760.rc1695558580@nixpkgs.nixlore.dev>
In-Reply-To: <330760.rc1695014868@nixpkgs.nixlore.dev>
References: <330760@nixpkgs.nixlore.dev> <330760.rc1695014868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330760#discussion_r1695558580
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -92,6 +98,8 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # requires puresasl
>      "tests/unit/advanced/test_auth.py"
> +    # Uses asyncore, which is deprecated in python 3.12+
> +    "tests/unit/io/test_asyncorereactor.py"

Added this patch and a previous one that drops mock as a dependency(since it's needed for the suggested patch to apply)
