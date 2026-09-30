From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<pkg>.overridePythonAttrs { .. }` does not support `.override`
Date: Wed, 30 Sep 2026 12:22:30 +0000
Message-ID: <370936.c5911211639@nixpkgs.nixlore.dev>
In-Reply-To: <370936@nixpkgs.nixlore.dev>
References: <370936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370936#issuecomment-5911211639
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this as well while using the weblate module, where setting a package with custom additional dependencies through `package = pkgs.weblate.overridePythonAttrs (...);` now errors:

``` 
error: attribute 'override' missing
at /nix/store/0m7d5p4262m5bv2jynm6zpcfgkwca855-source/nixos/modules/services/web-apps/weblate.nix:23:22:
  weblate = prev.toPythonModule (
    (cfg.package.override { python3 = python; }).overridePythonAttrs (old: {
```

I worked around this with the help of `lib.makeOverridable`:

```nix
    package = lib.makeOverridable (
      overrides:
      (pkgs.weblate.override overrides).overridePythonAttrs (old: {
        # ...
      })
    ) { };
```
