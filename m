From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virtualisation.oci-containers.containers.<name>.login` fails when the registry is down or you're offline
Date: Sat, 10 Feb 2024 06:42:48 +0000
Message-ID: <287673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287673
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I need to have a container that requires logging into the registry to pull the image. So I setup `virtualisation.oci-container.containers.<name>.login`.

It works fine. But when the registry is down or when I'm offline, restarting the `systemd` service will fail because I failed the `ExecStartPre` step which is the step where the `docker login` command is called. This happened to me when I restarted my computer and my DNS server was down (`network-online.target` is reported to be started even without DNS resolution).

I think the `ExecStartPre` should check if the image exists locally before trying to login. First, this solves my problem as described above, Second, this prevent unneeded logging into the registry because I don't think there's any other reason to log into the registry when you are not pulling image from the registry.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have your DNS nameserver to down, maybe make it resolves to something else.
2. Restart the `<docker|podman>-<container-name>.service`

It will fail 5 times and stop trying because of `systemd`

### Expected behavior
I think the better approach is login to the registry **only when** the image is available locally. Maybe change this:
https://github.com/NixOS/nixpkgs/blob/f8e2ebd66d097614d51a56a755450d4ae1632df1/nixos/modules/virtualisation/oci-containers.nix#L254-L259

To something like this:
```
        ${optionalString (isValidLogin container.login) ''
          ${cfg.backend} image inspect ${cfg.image} >/dev/null ||
          ${cfg.backend} login \
          ${container.login.registry} \
          --username ${container.login.username} \
          --password-stdin < ${container.login.passwordFile}
        ''}
```
### Notify maintainers

@adisbladis @lf- @gador

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 24.05 (Uakari), 24.05.20240207.f8e2ebd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287673
