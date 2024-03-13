From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Wed, 13 Mar 2024 09:03:33 +0000
Message-ID: <291462.rc1522799362@nixpkgs.nixlore.dev>
In-Reply-To: <291462.patch.d8303e30f5b2@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev> <291462.patch.d8303e30f5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#discussion_r1522799362
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "magika";
> +  version = "0.5.0";
> +  pyproject = true;
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {

no need to change, but generally fetching from git repo is preffered over fetching from pypi

this is because pypi published packages ofthen don't have ~~source code~~ tests
