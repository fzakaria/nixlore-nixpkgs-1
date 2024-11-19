From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 19 Nov 2024 16:37:04 +0000
Message-ID: <357313.rc1848694682@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848640430@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848640430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1848694682
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    interegular
> +    jsonschema
> +  ];
> +

I hand-checked the set of dependencies. Upstream has a bunch of dependencies in there that are not even used anywhere in the project. Also, some of the dependencies are only used in benchmarks and not the test suite.

Should I still add them?

Done: put the Python test dependencies in `optionalDependencies.test`.
