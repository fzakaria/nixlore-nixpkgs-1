From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonRelaxDepsHook` doesn't work for `pyproject.toml` constraints?
Date: Wed, 17 Jul 2024 14:56:44 +0000
Message-ID: <327941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327941
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this intentional? A common anti pattern in Nixpkgs is stuff like this:

```nix
    substituteInPlace pyproject.toml \
      --replace-fail "numpy >=2.0.0rc1" "numpy"
```

Also the docs don't mention the fact that it is actually working on the `METADATA` file and not `setup.{py,cfg}` or any other creative way that dependencies can be specified.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327941
