From: "wjakob" <wjakob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Mon, 11 Mar 2024 22:11:43 +0000
Message-ID: <286125.rc1520487785@nixpkgs.nixlore.dev>
In-Reply-To: <286125.rc1497293533@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.rc1497293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1520487785
X-GitHub-Login: wjakob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wjakob";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-MkbdjUL9ZC/JVBCSCgNLqTObISczPhJtDKKOSa85gmA=";
> +    fetchSubmodules = true;

Hi @phiadaarr ,

👋 Author here  ;-). Indeed, it would be good if you could leave this untouched since it affects ABI stability. If you have a Python process that imports multiple nanobind-based packages, the nanobind lib in each extension will talk to the others, and they will exchange internal data structures to enable inter-module data structure exchange. The robin_map data structure is part of this ABI contract. I am not saying that this is likely, but two identical nanobind versions referencing incompatible robin_map versions could hypothetically lead to undefined behavior.
