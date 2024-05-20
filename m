From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Mon, 20 May 2024 23:47:38 +0000
Message-ID: <311759.rc1607408292@nixpkgs.nixlore.dev>
In-Reply-To: <311759.rc1601107501@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.rc1601107501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1607408292
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  fetchFromGitHub,
> +  flit-core
> +}:
> +buildPythonPackage rec {
> +  pname = "esper";
> +  version = "3.2";
> +  pyproject = true;
> +

[Esper README](https://github.com/benmoran56/esper?tab=readme-ov-file#compatibility) says:
> *Esper attempts to target all currently supported Python releases (any Python version that is not EOL).*

To me, it sounds reasonable to keep the derivation without `pythonOlder` check
