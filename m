From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Fri, 21 Feb 2025 04:49:01 +0000
Message-ID: <339228.rc1964839783@nixpkgs.nixlore.dev>
In-Reply-To: <339228.rc1964549484@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.rc1964549484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1964839783
X-GitHub-Login: kirillrdy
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

```
python  -m venv venv
pip install -e .
python -c "import sys; print(sys.path)"
```
you can see that editable install is last in path ( appended ), and overrides via PYTHONPATH still possible

we have same behavior
