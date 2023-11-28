From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] python3.pkgs.pythonRuntimeDepsCheckHook: init
Date: Tue, 28 Nov 2023 15:31:07 +0000
Message-ID: <270457.c1830086703@nixpkgs.nixlore.dev>
In-Reply-To: <270457@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457#issuecomment-1830086703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flask_sqlalchemy-3.1.1-py3-none-any.whl
  - sqlalchemy>=2.0.16 not satisifeid by version 2.0.21.dev0
```

Why is the version we pull from the tag 2.0.21.dev0? And why is that not greater than or equal 2.0.16?

```python
    if package.version not in requirement.specifier:
        error(
            f"{package_name}{requirement.specifier} not satisifeid by version {package.version}"
        )
        return False
```

Not the whole truth. I delegate that to `packaging.Requirement`.

Solved in https://github.com/NixOS/nixpkgs/pull/270457/commits/bdbeb01834f7dc6b72905e0d790a6ebfe4790640.
