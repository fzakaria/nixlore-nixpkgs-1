From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Fri, 06 Dec 2024 23:25:25 +0000
Message-ID: <320783.rc1874116482@nixpkgs.nixlore.dev>
In-Reply-To: <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874116482
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +              py_limited_api=True,
> +            )
> +          ],
> +        )
> +      '')
> +      (writeTextDir "pyproject.toml" ''
> +        [build-system]
> +        requires = ["setuptools>=42", "wheel"]

Probably not a big deal, but that hard-coded value has a bit of a smell to me. We probably can get that from our `buildPythonPackage`, although it doesn't make much sense to change this file on every dependency bump. But at the very least we should document why it's hard-coded and why that value, so future readers will know when to touch it.
