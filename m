From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: `tailscale up` not run in Stopped status
Date: Thu, 22 May 2025 20:52:23 +0000
Message-ID: <409899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409899
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`tailscale up` is basically only run once, as the script only executes `tailscale up` if the `BackendState` is `NeedsLogin` or `NeedsMachineAuth`:

https://github.com/NixOS/nixpkgs/blob/20752397049c5a619960ec90feb4e35fa9887fc1/nixos/modules/services/networking/tailscale.nix#L196

I would suggest adding `Stopped` to the above linked condition, then it is much easier to make `tailscaled-autoconnect` rerun `tailscale up`.

### Steps to reproduce

I've noticed this after running `k3s-killall.sh` removed my `advertise-routes`, it does `tailscale set --advertise-routes=`. I've expected that after rebooting the server or restarting the `tailscaled-autoconnect` service that it executes the `tailscale up` command

1. Configure tailscale `extraUpFlags`: `--advertise-routes=192.168.0.0/24`
2. Authenticate to tailscale and verify that the machine advertises the routes
3. Run `k3s-killall.sh` (or just `tailscale set --advertise-routes=`)
4. See that the routes are not being advertised anymore: "1 route is approved but not advertised anymore" in the tailscale admin panel
5. Restart the node
6. See that the routes are still not being advertised

### Expected behaviour

`tailscaled-autoconnect` should also run if `BackendState` is `Stopped`.
That's also not 100% the best, but after `tailscale down` followed by a reboot or `nixos-rebuild switch` the `tailscaled-autoconnect` service would again reconnect.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/admin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/admin/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/admin/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/admin/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3wjksgagl85ixhwxb3azbg12sqsp61in-lix-2.91.1/share`
 - nixpkgs: `/nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source`

### Notify maintainers

@martinbaillie @mfrw 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409899
