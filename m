From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: makehuman
Date: Fri, 04 Jul 2025 15:50:38 +0000
Message-ID: <422450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422450
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Add makehuman to your systemPackages on latest nixos-unstable
- nixos-rebuild
- See error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300618440

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/cp35c5l1mbq0dgkhvm1vm3sbx7bpfb6i-makehuman-source
unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/build/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/build/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead
```
### Additional context

Upstream issue and PR, maybe the patch could be pulled to nixpkgs if upstream doesn't merge it (last commit was over an year ago, not sure how alive the project still is unfortunately):

- https://github.com/makehumancommunity/makehuman/issues/270
- https://github.com/makehumancommunity/makehuman/pull/271

For now I'm just using overrideAttrs to override the source, which builds fine:
```nix
    (pkgs.makehuman.overrideAttrs (oldAttrs: rec {
      source = pkgs.fetchFromGitHub {
        owner = "slashdottir";
        repo = "makehuman";
        rev = "fix_numpy_tostring";
        hash = "sha256-Kg47VUE7cJN4thEhxFCK7UeDPaHTfDJr0Vk6boEp8Y8=";
        name = "makehuman-source";
      };
    }))
```
Another option would probably be just forcing an old python version on it.

Edit: While it builds fine, it crashes at launch. Also an upstream issue, https://github.com/makehumancommunity/makehuman/issues/272. It seems that forcing an old python version might fix this, but I haven’t tried yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

@elisesouche

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422450
