From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kresd: incorrect address specification when listening to an interface
Date: Fri, 10 Nov 2023 08:56:58 +0000
Message-ID: <266629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266629
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In the option docs of `services.kresd.listenPlain` is written:

>  For detailed syntax see ListenStream in `systemd.socket(5)`

But including an interface in `services.kresd.listenPlain` (or other `listen` options) results in "incorrect address specification".

### Steps To Reproduce

Steps to reproduce the behavior:
1. set `services.kresd.listenPlain` to `[":53%ve-+"]` (listen to nixos containers)
2. rebuild
3. error: services.kresd.*: incorrect address specification ':53%ve'

### Expected behavior

Support systemd syntax as written in the option docs. [`listen()`](https://knot-resolver.readthedocs.io/en/stable/daemon-bindings-net_server.html#net.listen) seems to support interfaces.

Ideally, support the `+` syntax or add a `listenToContainers` option that adds appropriate lua code to the configuration.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I'm trying to use simple-nixos-mailserver (that recommends kresd) together with nixos containers

### Notify maintainers

@vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266629
