From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Tue, 03 Sep 2024 11:34:48 +0000
Message-ID: <339228.rc1741901135@nixpkgs.nixlore.dev>
In-Reply-To: <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1741901135
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/editable.nix b/pkgs/development/interpreters/python/editable.nix
> @@ -0,0 +1,93 @@
> [...]
> +      ;
> +    dependencies = dependencies';
> +
> +    pyproject = true;
> +
> +    unpackPhase = ''
> +      cp ${pyproject'} pyproject.toml
> +      echo 'import os.path, sys; sys.path.append(os.path.expandvars("${root}"))' > _${pname}.pth

Shouldn't we prepend to `sys.path`? Otherwise it will be difficult to temporarily do an editable install of i.e. `requests` locally if there's a another `requests` somewhere in the dependency tree.

I know that's not your primary use-case, but think this should work in more use-cases if we prepend.
