From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Sun, 30 Mar 2025 17:47:06 +0000
Message-ID: <394651.rc2020216462@nixpkgs.nixlore.dev>
In-Reply-To: <394651.patch.de290fd512e2@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.patch.de290fd512e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020216462
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-yaml/default.nix b/pkgs/development/python-modules/tree-sitter-yaml/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +buildPythonPackage {
> +  pname = "tree-sitter-yaml";
> +  inherit version src;
> +  pyproject = true;
> +  disabled = pythonOlder "3.9";
> +
> +  cargoDeps = rustPlatform.importCargoLock {

In two places we have an importCargoLock, did you try fetchCargoVendor ?
If you did and it didnt work, no problems, we should just leave a comment as to what the error was and when potentially we might be able to change it.
If we have a possibility not to commit the cargo lock file to git that would be a big improvement.
