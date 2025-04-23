From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/healthchecks: migration fails due to pydantic schema
Date: Wed, 23 Apr 2025 03:39:20 +0000
Message-ID: <401010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401010
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Upon switching into a new build, I am greeted with a failure in `healthchecks-migration.service`.

```
Apr 22 17:33:24 nas manage.py[355226]: pydantic_core._pydantic_core.SchemaError: Error building "model" validator:
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Error building "function-before" validator:
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Error building "model-fields" validator:
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Field "grace":
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Error building "default" validator:
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Error building "function-before" validator:
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Error building "nullable" validator:
Apr 22 17:33:24 nas manage.py[355226]:   SchemaError: Error building "timedelta" validator:
Apr 22 17:33:24 nas manage.py[355226]:   TypeError: 'int' object cannot be converted to 'PyDelta'
Apr 22 17:33:24 nas systemd[1]: healthchecks-migration.service: Main process exited, code=exited, status=1/FAILURE
```

I suspect this is the issue, which has a fix merged: https://github.com/pydantic/pydantic/issues/11655

Unfortunately I can't seem to confirm the fix, as my attempt at an overlay isn't working (below);

### Steps to reproduce

Update nixpkgs-unstable with an existing healthchecks instance and `nixos-rebuild switch`

### Expected behaviour

Migration completes without error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I fiddled with trying to override `pydantic-core` in the context of `healthchecks` for an hour and a half now, not sure what I'm doing wrong. Having read the manual, the python section, a dozen blog posts, and everything I can find on the forum... I give up.

Possible issues:
- pydantic is in the healthchecks package inputs (not pydantic-core directly) -- maybe I need to override this instead?
- healthchecks overrides python (to change the django version) -- perhaps the overrides need to be composed?

This doesn't even prompt me to fix the hash, so doesn't seem to even be evaluated.

Tried using `pythonPackagesExtensions` instead, but that overrides things globally and broke a bunch of other packages -- hoping to only override the version that healthchecks uses.

```nix
(
  _: prev: {
    healthchecks =
      let
        py = prev.python3.override {
          self = py;
          packageOverrides = _: pyprev: {
            pydantic-core = pyprev.pydantic-core.overridePythonAttrs {
              version = "2.34.1";
              src = prev.fetchFromGitHub {
                owner = "pydantic";
                repo = "pydantic-core";
                tag = "v2.34.1";
                hash = "";
              };
            };
          };
        };
      in
      prev.healthchecks.override {
        python3 = py;
      };
  }
)
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05.20250410.060577c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5hf8lvisl3ny02ass03cifb6ynsl6vin-source`

### Notify maintainers

@phaer (for the package at least, nobody listed for the module) -- thanks for taking a look if you have time.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401010
