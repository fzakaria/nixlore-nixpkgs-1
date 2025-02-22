From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sat, 22 Feb 2025 21:10:45 +0000
Message-ID: <384329.rc1966602421@nixpkgs.nixlore.dev>
In-Reply-To: <384329.r2635291436@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.r2635291436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966602421
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/fix-pyproject-toml-typo.patch b/pkgs/development/python-modules/multivolumefile/fix-pyproject-toml-typo.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -2,7 +2,7 @@
> + requires = ["setuptools>=42", "wheel", "setuptools_scm[toml]>=3.5.0"]
> + build-backend = "setuptools.build_meta"
> + 
> +-[tools.setuptools_scm]
> ++[tool.setuptools_scm]

Not sure what's preferred, but this could also be patched using [`substituteInPlace`](https://nixos.org/manual/nixpkgs/unstable/#fun-substitute), instead of maintaining a patch file.

E.g:

```nix
postPatch = ''
  # Fix typo: `tools` -> `tool`
  substituteInPlace pyproject.toml \
      --replace-fail 'tools.setuptools_scm' 'tool.setuptools_scm'
'';
```

I think for simple substitutions, this is usually better than a patch file. IMO it's also a little more readable as you can see what is being changed while reading the package file, without having to open a patch file.
