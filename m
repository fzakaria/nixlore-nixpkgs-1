From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea-actions-runner: error="unauthenticated: unregistered runner" unless .runner is deleted
Date: Sat, 17 May 2025 15:22:31 +0000
Message-ID: <408019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408019
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

~- Unstable (25.05)~
- Unstable (26.05) --> Same issue remained.

### Describe the bug

If the Forgejo runner token is reset and a new token is set, at rebuilt `gitea-runner` fails with `msg="fail to invoke Declare" error="unauthenticated: unregistered runner"`.

That's due to `.runner` file in `/var/lib/private/gitea-runner/default/.runner`. If this file is manually deleted, the rebuilt is successful.

### Steps to reproduce

1. On your Forgejo instance (might also not work with Gitea?), go to `user/settings/actions/runners/`
2. Reset registration token
3. Set the new token in the configuration with either `token` or `tokenFile` option:

```nix
gitea-actions-runner = {
      package = pkgs.forgejo-runner;
      instances.default = {
        enable = true;
        name = "default";
        url = forgejoRootUrl;
        #tokenFile = config.sops.secrets.token.path;
        token = "";
        labels = [
          "debian-latest:docker://node:23-bookworm"
        ];
      };
    };
```

4. Try to rebuild --> it'll fail
5. Delete `/var/lib/private/gitea-runner/default/.runner` and rebuild.

### Expected behaviour

The rebuild if successful even if the registration token changes

### Screenshots

_No response_

### Relevant log output

```console
May 17 18:09:46 nix-services act_runner[15025]: time="2025-05-17T18:09:46+03:00" level=error msg="fail to invoke Declare" error="unauthenticated: unregistered runner"
May 17 18:09:46 nix-services act_runner[15025]: Error: unauthenticated: unregistered runner
```

### Additional context

In theory, `/var/lib/private/gitea-runner/default/` is persistent data? It's important to only delete `.runner` file and nothing else.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source`


### Notify maintainers

@hexa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408019
