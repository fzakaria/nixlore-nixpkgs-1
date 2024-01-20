From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sat, 20 Jan 2024 15:35:44 +0000
Message-ID: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title mentions, a rootless podman container is unable to resolve DNS after enabling systemd-resolved via the `services.resolved` module.

Since home-manager does not have a module for rootless podman containers, I am manually creating a systemd service to start a Gitea container at boot ([source](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/services/podman-gitea-govinda.nix)). This Gitea container handles my personal Gitea instance where I have a push mirror to my GitHub repositories. I push to Gitea which in turn pushes to GitHub.

With `services.resolved.enable = true;` in my `configuration.nix` file, I get the following error in the container's logs:
```
2024/01/20 19:04:25 ...irror/mirror_push.go:164:func1() [E] Error pushing /data/git/repositories/thefossguy/dotfiles.git mirror[4] remote remote_mirror_XXXXXXXXXX: push failed: exit status 128 - fatal: unable to access 'https://github.com/thefossguy/dotfiles/': Could not resolve host: github.com
 - fatal: unable to access 'https://github.com/thefossguy/dotfiles/': Could not resolve host: github.com
 - fatal: unable to access 'https://github.com/thefossguy/dotfiles/': Could not resolve host: github.com

2024/01/20 19:04:25 ...irror/mirror_push.go:112:SyncPushMirror() [E] SyncPushMirror [mirror: 4][repo: <Repository 5:thefossguy/dotfiles>]: push failed: exit status 128 - fatal: unable to access 'https://github.com/thefossguy/dotfiles/': Could not resolve host: github.com
 - fatal: unable to access 'https://github.com/thefossguy/dotfiles/': Could not resolve host: github.com
 - fatal: unable to access 'https://github.com/thefossguy/dotfiles/': Could not resolve host: github.com
```
Since `aardvark-dns` is the DNS server that the upstream (Podman) documentation recommends, I also tried putting `aardvark-dns` in the `PATH` environment for the systemd user service like so:
```diff
-          Environment = [ "PODMAN_SYSTEMD_UNIT=%n" ];
+          Environment = [
+            "PODMAN_SYSTEMD_UNIT=%n"
+            "PATH=\"${pkgs.aardvark-dns}/bin\""
+          ];
```
But this doesn't seem to work either.

### Steps To Reproduce
1. Ensure that `services.resolved` is disabled/unset.
2. Use [my nix file](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/services/podman-gitea-govinda.nix) to create a systemd service for the container. (Or just run apache/httpd instead of copying unnecessary lines of code.)
3. Enter container using `podman exec -it gitea-govinda sh`.
4. From the container's shell, running `nslookup github.com` should give you a familiar, positive-feeling output.
5. Enable `services.resolved` in the NixOS configuration and reboot (haven't tried with a `nixos-rebuild switch`).
6. Enter container using `podman exec -it gitea-govinda sh`.
7. From the container's shell, running `nslookup github.com` would result in some sort of error. It says `;; connection timed out; no servers could be reached` on my end.

### Expected behavior
I expect the DNS lookup to work since the distros (RHEL and Fedora) where Podman is the first class citizen does use systemd-resolved and DNS lookup does work there.

### Screenshots
**N/A**

### Additional context
**N/A**

### Notify maintainers

Pinging the last three people that modified this module: @benaryorg @RaitoBezarius @roberth

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.73, NixOS, 23.11 (Tapir), 23.11.3326.d2003f2223cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282361
