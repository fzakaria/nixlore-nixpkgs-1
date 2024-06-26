From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 18:06:39 +0000
Message-ID: <320783.rc1655317014@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653241807@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653241807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1655317014
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +                name="_binding",
> +                sources=["${snakeCaseName}/binding.c"],
> +                extra_objects = ["${grammarDrv}/parser"],
> +                extra_compile_args=(
> +                  ["-std=c11"] if system() != 'Windows' else []
> +                ),
> +                define_macros=[
> +                  ("Py_LIMITED_API", "0x03080000"),

That should be documented, and based on that you should also set `disabled = pythonOlder "3.8"`
