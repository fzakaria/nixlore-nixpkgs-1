From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.statsd broken
Date: Fri, 20 Oct 2023 12:41:44 +0000
Message-ID: <262289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262289
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
services.statsd.enable=true;
```
error: attribute 'statsd' missing

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/monitoring/statsd.nix:129:13:

          128|     users.users.statsd = {
          129|       uid = config.ids.uids.statsd;
             |             ^
          130|       description = "Statsd daemon user";
(use '--show-trace' to show detailed location information)
```
### Steps To Reproduce
Steps to reproduce the behavior:
services.statsd.enable=true;

### Expected behavior
Run the statsd service without failing

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4407.80c1aab72515`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262289
