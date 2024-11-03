From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 18:33:09 +0000
Message-ID: <351734.rc1827039743@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1827016958@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1827016958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827039743
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pypa-build-hook-test.nix b/pkgs/development/interpreters/python/hooks/pypa-build-hook-test.nix
> @@ -10,21 +10,23 @@
>      '';
>      # the source of the example project
>      projectSource = runCommand "my-project-source" {} ''
> -      mkdir -p $out/src
> +      mkdir -p $out/src/my_project
>        cp ${pyprojectToml} $out/pyproject.toml
> -      touch $out/src/__init__.py
> +      touch $out/src/my_project/__init__.py

This change makes it closer to how an actual project would be structured. The resulting package after this change could be Python-imported like `import my_project`.

Such change is not strictly necessary to build the test anyway.
