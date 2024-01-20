From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner options are deprecated
Date: Sat, 20 Jan 2024 06:20:28 +0000
Message-ID: <282238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282238
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The gitlab-runner module encourages users to use `REGISTRATION_TOKEN`, which is a deprecated option. The value as of Gitlab 16 should be `CI_SERVER_TOKEN`. Between version 16 (current) and 18 the project plans to deprecate the older method and argument. At the same time, the server no longer accepts a runner dictating its own options such as tags.

The module should be updated to tell users to use the new method. This will involve updating the `REGISTRATION_TOKEN` documentation as well as removing several options that are supported which cause the registration step to error when passed alongside the new workflow. Because those options are included with the module, at present, they can result in the runner service failing to start if `CI_SERVER_TOKEN` is used.

### Expected behavior
The registration flow deprecated by upstream should be removed from the modules. The server already ignores those values and the runner registration process will warn (deprecated method) or error (new method).

### Additional context
Gitlab's discussion of the changeover is [explained in the Gitlab docs](https://docs.gitlab.com/ee/ci/runners/new_creation_workflow.html)

### Notify maintainers

@globin @krav @talyz @yayayayaka @yuka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282238
