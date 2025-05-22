From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logging-tree: Init at 1.10
Date: Thu, 22 May 2025 14:41:10 +0000
Message-ID: <408583.rc2102741579@nixpkgs.nixlore.dev>
In-Reply-To: <408583.patch.06b8eafa8ebc@nixpkgs.nixlore.dev>
References: <408583@nixpkgs.nixlore.dev> <408583.patch.06b8eafa8ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408583#discussion_r2102741579
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logging-tree/default.nix b/pkgs/development/python-modules/logging-tree/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  # Based on tox.ini
> +  checkPhase = ''
> +    python -m unittest discover logging_tree
> +  '';

Does
```
nativeCheckInputs = [ unittestCheckHook ];
```

work?
