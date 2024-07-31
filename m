From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 09:33:31 +0000
Message-ID: <331157.rc1698211136@nixpkgs.nixlore.dev>
In-Reply-To: <331157.patch.994f07afddb8@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.patch.994f07afddb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1698211136
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pywebcopy";
> +  version = "7.0.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I was able to run tests by fetching from github

you need to add   `nativeCheckInputs = [ pytestCheckHook ];`
