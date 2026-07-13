From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.toPythonApplication: should "remove" propagatedBuildInputs
Date: Mon, 13 Jul 2026 18:59:00 +0000
Message-ID: <302376.c4961525369@nixpkgs.nixlore.dev>
In-Reply-To: <302376@nixpkgs.nixlore.dev>
References: <302376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302376#issuecomment-4961525369
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell This is why ~all the `pyproject.nix`/`uv2nix` templates start with `unset PYTHONPATH`:
- https://github.com/pyproject-nix/pyproject.nix/blob/master/templates/impure/flake.nix#L34
- https://github.com/pyproject-nix/uv2nix/blob/master/templates/hello-world/flake.nix#L86

This issue is more fundamental than just `toPythonApplication` and extremely hard to solve, it would cause massive workflow breakages for people to actually solve this.

You would not be able to allow this in the future, just as an example:
```nix
pkgs.mkShell {
  packages = [
    python3Packages.requests
    python3Packages.pillow
  ];
}
```
but instead have to use a wrapped form:
```nix
pkgs.mkShell {
  packages = [
    (python3.withPackages(ps: [ ps.requests ps.pillow ])`
  ];
}
```

This change would be very good, but not something I'm going to pursue.
