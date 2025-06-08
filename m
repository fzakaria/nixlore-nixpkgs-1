From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Sun, 08 Jun 2025 20:46:36 +0000
Message-ID: <405037.rc2134823029@nixpkgs.nixlore.dev>
In-Reply-To: <405037.rc2134426014@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.rc2134426014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2134823029
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +let
> +  typedload = buildPythonPackage rec {
> +    pname = "typedload";
> +    version = "2.37";
> +    format = "pyproject";
> +
> +    src = fetchPypi {

Just for the record, this change also involved adding a couple of `preBuild` commands since the upstream tarball does not come with a `pyproject.toml` file, one must be generated, and it also contains an additional Python module directory that should be removed when building `typedload` itself.
