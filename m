From: "nivaddo" <nivaddo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: forgejo-lts-7.0.13
Date: Sat, 15 Mar 2025 00:20:31 +0000
Message-ID: <389977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389977
X-GitHub-Login: nivaddo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

As far as i know, just enabling it.
```
    services.forgejo = {
      enable = true;
      stateDir = "/var/lib/forgejo";
      database.type = "postgres";
      lfs.enable = true;
      settings = {
        server = {
          ROOT_URL = "https://git.${cfg.domain}";
          HTTP_PORT = cfg.port;
          LANDING_PAGE = "explore";
        };
        service = {
          DISABLE_REGISTRATION = false;
          ALLOW_ONLY_EXTERNAL_REGISTRATION = true;
          SHOW_REGISTRATION_BUTTON = false;
          ENABLE_OPENID_SIGNIN = false;
          ENABLE_OPENID_SIGNUP = true;
          WHITELISTED_URIS = "auth.redacted.org";
        };
        log.LEVEL = "Info";
      };
      dump = {
        enable = true;
        backupDir = "/srv/forgejo";
        interval = "06:00";
        type = "tar.zst";
      };
    };
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292062643

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fc2brvd9vxwa3abjwvxj03npcmgvbaxy-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/z37y57cp2n3fai1sjvr7221k41hprrf5-static-root-path.patch
patching file modules/setting/server.go
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
failed to initialize build cache at /homeless-shelter/.cache/go-build: mkdir /homeless-shelter: permission denied
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
Building subPackage ./contrib/environment-to-ini
buildPhase completed in 2 minutes 47 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
?       code.gitea.io/gitea     [no test files]
ok      code.gitea.io/gitea/build/codeformat    0.009s
ok      code.gitea.io/gitea/cmd 1.440s
?       code.gitea.io/gitea/cmd/forgejo [no test files]
?       code.gitea.io/gitea/contrib/backport    [no test files]
?       code.gitea.io/gitea/contrib/environment-to-ini  [no test files]
?       code.gitea.io/gitea/contrib/fixtures    [no test files]
ok      code.gitea.io/gitea/models      1.302s
ok      code.gitea.io/gitea/models/actions      0.427s
ok      code.gitea.io/gitea/models/activities   1.088s
?       code.gitea.io/gitea/models/admin        [no test files]
ok      code.gitea.io/gitea/models/asymkey      0.852s
ok      code.gitea.io/gitea/models/auth 1.527s
ok      code.gitea.io/gitea/models/avatars      0.549s
ok      code.gitea.io/gitea/models/db   1.135s
?       code.gitea.io/gitea/models/db/install   [no test files]
ok      code.gitea.io/gitea/models/db/paginator 0.491s
ok      code.gitea.io/gitea/models/dbfs 0.405s
ok      code.gitea.io/gitea/models/forgejo/semver       0.607s
ok      code.gitea.io/gitea/models/git  0.738s
ok      code.gitea.io/gitea/models/issues       5.298s
ok      code.gitea.io/gitea/models/organization 1.617s
ok      code.gitea.io/gitea/models/packages     0.550s
?       code.gitea.io/gitea/models/packages/alpine      [no test files]
?       code.gitea.io/gitea/models/packages/conan       [no test files]
?       code.gitea.io/gitea/models/packages/conda       [no test files]
?       code.gitea.io/gitea/models/packages/container   [no test files]
?       code.gitea.io/gitea/models/packages/cran        [no test files]
?       code.gitea.io/gitea/models/packages/debian      [no test files]
?       code.gitea.io/gitea/models/packages/nuget       [no test files]
?       code.gitea.io/gitea/models/packages/rpm [no test files]
?       code.gitea.io/gitea/models/perm [no test files]
ok      code.gitea.io/gitea/models/perm/access  0.718s
ok      code.gitea.io/gitea/models/project      0.537s
?       code.gitea.io/gitea/models/pull [no test files]
ok      code.gitea.io/gitea/models/repo 1.921s
?       code.gitea.io/gitea/models/secret       [no test files]
?       code.gitea.io/gitea/models/shared/types [no test files]
ok      code.gitea.io/gitea/models/system       0.727s
ok      code.gitea.io/gitea/models/unit 0.014s
?       code.gitea.io/gitea/models/unittest     [no test files]
ok      code.gitea.io/gitea/models/user 1.267s
ok      code.gitea.io/gitea/models/webhook      0.385s
ok      code.gitea.io/gitea/modules/actions     0.121s
ok      code.gitea.io/gitea/modules/activitypub 3.248s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250305.d69ab0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/b19xi89pgm1arig3l9xqn1h81zjd1j91-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/389977
