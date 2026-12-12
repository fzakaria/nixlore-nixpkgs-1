From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.lightgbm: 4.7.0 installs only lib_lightgbm.so, Python sources missing
Date: Sat, 12 Dec 2026 14:15:59 +0000
Message-ID: <601368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601368
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212141559.zI3H5uPG989eEKednQZ8inyAUqjza2wWJk3L16Y7fGk@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`python3Packages.lightgbm` 4.7.0 installs only the compiled library. The Python sources are missing from the output:
```
lib/python3.14/site-packages/lightgbm/lib/lib_lightgbm.so
lib/python3.14/site-packages/lightgbm-4.7.0.dist-info/...
```
There's no `__init__.py`, `basic.py`, `engine.py` and so on. Because of the leftover `lightgbm/lib/` directory, `import lightgbm` still works, but it imports an empty namespace package. So `pythonImportsCheck = [ "lightgbm" ]` passes, and anything that uses the API fails:
```
>>> import lightgbm
>>> lightgbm.__file__, lightgbm.__path__
(None, _NamespacePath(['.../site-packages/lightgbm']))
>>> lightgbm.Booster
AttributeError: module 'lightgbm' has no attribute 'Booster'
>>> import lightgbm.basic
ModuleNotFoundError: No module named 'lightgbm.basic'
```
Python 3.13 and 3.14 are both affected. Seen on nixos-unstable `0bb2eedc` (2026-11-01) and still present on `a349d4b3` (2026-12-12), same output path `qpw06wn10lmlh191amas1h4ki48rlrz1-python3.14-lightgbm-4.7.0`.

### Expected behaviour

The output contains the `lightgbm` Python package, and `lightgbm.Booster` and the rest of the API are available.

### Possible fix

This override works for me on x86_64-linux (the API imports and a model loads with `lgb.Booster(model_file=...)`):
```nix
lightgbm = super.lightgbm.overridePythonAttrs (old: {
  postUnpack = (old.postUnpack or "") + ''
    cp -r source/python-package/lightgbm source/
    cp source/VERSION.txt source/lightgbm/
    rm source/.gitignore
  '';
  pythonImportsCheck = [ "lightgbm" "lightgbm.basic" ];
});
```
### Steps to reproduce
```sh
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a349d4b3ce421fa2a68b233bf13609665ebf0884.tar.gz \
  -p "python3.withPackages (ps: [ ps.lightgbm ])" \
  --run "python -c 'import lightgbm; print(lightgbm.Booster)'"
```
### Expected behaviour

The output contains the `lightgbm` Python package, and `lightgbm.Booster` and the rest of the API are available.

### Relevant log output
```console
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import lightgbm; print(lightgbm.Booster)
                           ^^^^^^^^^^^^^^^^
AttributeError: module 'lightgbm' has no attribute 'Booster'
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@flokli @teh

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601368
