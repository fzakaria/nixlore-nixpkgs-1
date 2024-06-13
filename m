From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Thu, 13 Jun 2024 19:21:17 +0000
Message-ID: <316901.rc1638769214@nixpkgs.nixlore.dev>
In-Reply-To: <316901.patch.b23bf0666645@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.patch.b23bf0666645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1638769214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-languages/default.nix b/pkgs/development/python-modules/tree-sitter-languages/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +  dependencies = [
> +    # https://github.com/grantjenks/py-tree-sitter-languages/issues/67
> +    tree-sitter0_21
> +  ];
> +  # Generate languages.so file (build won't fail without this, but tests will).
> +  preBuild = ''
> +    ${python.pythonOnBuildForHost}/bin/python build.py

```suggestion
    ${python.pythonOnBuildForHost.interpreter} build.py
```
