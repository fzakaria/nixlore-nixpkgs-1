From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Fri, 21 Feb 2025 05:04:59 +0000
Message-ID: <339228.rc1964852282@nixpkgs.nixlore.dev>
In-Reply-To: <339228.rc1964549484@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.rc1964549484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1964852282
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/editable.nix b/pkgs/development/interpreters/python/editable.nix
> @@ -0,0 +1,99 @@
> [...]
> +      ;
> +    dependencies = dependencies';
> +
> +    pyproject = true;
> +
> +    unpackPhase = ''
> +      python -c "import json, tomli_w; print(tomli_w.dumps(json.load(open('$pyprojectContentsPath'))))" > pyproject.toml
> +      echo 'import os.path, sys; sys.path.insert(0, os.path.expandvars("${root}"))' > _${pname}.pth

This is about nixpkgs, so if you get the same behavior with https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/sitecustomize.py active, that would be more convincing.

It makes overriding via pythonpath impossible for packages which one explicitly added as editables to be precise, far less drastic in scope.

PYTHONPATH is arguably subtly broken due to the way nixpkgs does input propagation in Python packages and handles the fallout, an issue which has been discussed at length so I am not sure whether a 4 month old, merged PR is the best way to do so again.
