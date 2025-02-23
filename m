From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tandoor-recipes: ModuleNotFoundError (debug_toolbar)
Date: Sun, 23 Feb 2025 00:41:19 +0000
Message-ID: <384379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384379
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I run tandoor-recipes it throws `ModuleNotFoundError: No module named 'debug_toolbar'`
Seems a buildinput is missing

### Steps to reproduce

install and run `tandoor-recipes`

### Expected behaviour

it should build tandoor-recipes, set up the database and run tests

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/648aqk9hgmbq12iwgf1519mq1pky9jq8-python3.11-tandoor-recipes-1.5.19/lib/tandoor-recipes/manage.py", line 15, in <module>
    execute_from_command_line(sys.argv)
  File "/nix/store/dh2k12sif0ns4lcb4azq2s265pzavwy0-python3.11-django-4.2.18/lib/python3.11/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
    utility.execute()
  File "/nix/store/dh2k12sif0ns4lcb4azq2s265pzavwy0-python3.11-django-4.2.18/lib/python3.11/site-packages/django/core/management/__init__.py", line 416, in execute
    django.setup()
  File "/nix/store/dh2k12sif0ns4lcb4azq2s265pzavwy0-python3.11-django-4.2.18/lib/python3.11/site-packages/django/__init__.py", line 24, in setup
    apps.populate(settings.INSTALLED_APPS)
  File "/nix/store/dh2k12sif0ns4lcb4azq2s265pzavwy0-python3.11-django-4.2.18/lib/python3.11/site-packages/django/apps/registry.py", line 91, in populate
    app_config = AppConfig.create(entry)
                 ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dh2k12sif0ns4lcb4azq2s265pzavwy0-python3.11-django-4.2.18/lib/python3.11/site-packages/django/apps/config.py", line 193, in create
    import_module(entry)
  File "/nix/store/3alx4nrhy7ss32i6fmfgj0hp96pfjvx6-python3-3.11.11/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'debug_toolbar'
```
### Additional context

I fixed this by adding the missing buildinput in an overlay:
```
{ config, pkgs, lib, ... }:

let
  unstable = import <nixpkgs-unstable> {
    config = config.nixpkgs.config;
  };
in {
  nixpkgs.overlays = [
    (self: super: {
      tandoor-recipes = unstable.tandoor-recipes.overridePythonAttrs (old: {
        propagatedBuildInputs =
          (old.propagatedBuildInputs or []) ++ [
            unstable.python3Packages.django-debug-toolbar
          ];
      });
    })
  ];

  # Rest of configuration...
}
```
although when I went to reproduce this in nixpkgs repo (so i could make a PR) I noticed it works just fine when it run `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`. The only noticable difference is that when I `nixos-rebuild test` it builds tandoor with python311 and when I run nix-build like that nix is using python312. So this may just be a red herring I guess.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.714287.a45fa362d887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@jvanbruegge
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384379
