From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Mon, 31 Mar 2025 03:35:25 +0000
Message-ID: <394651.rc2020375815@nixpkgs.nixlore.dev>
In-Reply-To: <394651.rc2020216462@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.rc2020216462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020375815
X-GitHub-Login: yzx9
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

Reasonable suggestion, I have change to `fetchCargoVendor`.
