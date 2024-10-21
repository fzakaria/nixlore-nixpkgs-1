From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: catatonit removed, preexisting containers broken
Date: Mon, 21 Oct 2024 08:40:04 +0000
Message-ID: <350186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350186
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Podman can't start preexisting containers that were created with an older deployment and `--init` if the newer deployment garbage-collects the older `catatonit` package, even if there's a newer one available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a container with `podman container run -it --name my-container --init busybox yes` (beware, it will print `y` a lot).
2. Upgrade NixOS to some new version that builds a newer `podman` & `catatonit` packages.
3. Reboot.
4. `nix-store --gc` and check out the older `catatonit` is gone.
5. `podman container start my-container`

### Expected behavior
The container starts using the newer `catatonit` init within.

### Additional context
I use NixOS and podman. NixOS is configured to regularly self-update and self-gc.

Some days I try to boot a stopped podman container that was started with `--init` and I get an error:
```
$ podman container start my-container
WARN[0000] Requested oom_score_adj=0 is lower than the current one, changing to 100 
Error: unable to start container "1f47173ae937fee32cf174cc2517553e7627de1b6a917994a5152d945edf96d6": crun: cannot stat `/nix/store/dlgpy69zzaxh3is7b1467z8dpijq85gc-catatonit-0.2.0/bin/catatonit`: No such file or directory: OCI runtime attempted to invoke a command that was not found
```
It seems the full path to catatonit is hardcoded in the container.

Luckily my containers are stateless and I use docker-compose, so I can make it work again by just running `docker compose up -d --force-recreate`. However this issue would be quite bad for stateful containers such as those created by distrobox.

Another workaround is to recover the missing catatonit version. In this particular case, it would be:

    nix-store -r /nix/store/dlgpy69zzaxh3is7b1467z8dpijq85gc-catatonit-0.2.0

I can also check that podman gets a new catatonit package configured. This is my `/etc/containers/containers.conf`:
```ini
[engine]
init_path = "/nix/store/zvm7hfcwg1yxlbfl6mhwb412i2za4fjf-catatonit-0.2.0/bin/catatonit"

[network]
cni_plugin_dirs = ["/nix/store/f5ab3qkymp1dp2rjg3zgh4rhpyfvphlw-cni-plugins-1.4.1/bin"]
network_backend = "netavark"
```
Maybe one solution would be to point to a mutable path in that configuration file. Something coming from the user or system profile, depending on how podman was installed. That way, updating catatonit wouldn't break preexisting containers (unless of course, the new `catatonit` package is broken).

### Notify maintainers

@saschagrunert @vdemeester

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241014.c0b1da3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/wdk3xa0vwx7swjdl1samf1bccvyyzfc1-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350186
