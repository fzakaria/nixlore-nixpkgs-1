From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 02:00:48 +0000
Message-ID: <320783.rc1653826029@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653246624@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653246624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653826029
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +buildPythonPackage {
> +  inherit version;
> +  pname = drvPrefix;
> +
> +  src = symlinkJoin {
> +    name = "${drvPrefix}-source";
> +    paths = [
> +      (writeTextDir "${snakeCaseName}/__init__.py"

[grantjenks/py-tree-sitter-languages](https://github.com/grantjenks/py-tree-sitter-languages) is using a deprecated API:

- code: https://github.com/grantjenks/py-tree-sitter-languages/blob/42f4baffec92848be4937b0cc52b2872201fe322/tree_sitter_languages/core.pyx#L14
- deprecation notice: https://github.com/tree-sitter/py-tree-sitter/tree/v0.21.3#build-from-source
- relevant discussion: https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500/7
