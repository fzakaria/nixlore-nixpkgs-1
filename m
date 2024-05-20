From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Mon, 20 May 2024 08:20:43 +0000
Message-ID: <311759.rc1606421626@nixpkgs.nixlore.dev>
In-Reply-To: <311759.rc1601107501@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.rc1601107501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1606421626
X-GitHub-Login: fabaff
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

> ...as it affects versions of python that are end-of-life ...

If something is end of life it doesn't mean that everybody stop using or depending on it. We still have limited Python 2.7 support because there is a need for that. Also, people do/have to do all kind of wired stuff to keep their Python things running. 

> ...aren't really a concern on the nixpkgs side (since we only have python311 & python312)

On `master` you can still use `python39Packages` or `python39Packages` (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/default.nix#L45) without any kind of additional work:

```bash
$ nix-build -A python39Packages.esper
this derivation will be built:
  /nix/store/nag0wfkqxw25qrjz7lab63dblgp8vc0w-python3.9-esper-3.2.drv
building '/nix/store/nag0wfkqxw25qrjz7lab63dblgp8vc0w-python3.9-esper-3.2.drv'...
[...]
Executing pythonImportsCheckPhase
/nix/store/d4kq9mn69l1ybqxy7b2zkv3m129cq3k5-python3.9-esper-3.2
```

> I was talking with weija and he said me the only the support for Python 3.11 and 3.12 is continuously guaranteed.

Yupp, Python 3.11 and Python 3.12 were the releases which are currently in the focus.
