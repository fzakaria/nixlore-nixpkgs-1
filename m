From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Jitsi
Date: Mon, 20 Nov 2023 04:34:07 +0000
Message-ID: <268636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268636
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set Flake input to NixOS Unstable
2. Add Jitsi Modules (Jitsi-Meet; Jitsi-Videobridge; Jitsi-Meet-Caddy; Jisti-Meet-Nginx - Disabled)
3. Run `cd /etc/nixos/ && nix flake update && nixos-rebuild switch`

### Build log

```
error: builder for '/nix/store/rnlhvsmxjsnsdzbhpva6ah4wyg3bmqcb-templated-jitsi-meet.drv' failed with exit code 1;
       last 4 log lines:
       > error: failed processing files:
       >   FailedJobs(
       >    "static/404.html": Permission denied (os error 13) at path "/build/static/.tmpLS7ja7"
       > )
       For full logs, run 'nix log /nix/store/rnlhvsmxjsnsdzbhpva6ah4wyg3bmqcb-templated-jitsi-meet.drv'.
error: 1 dependencies of derivation '/nix/store/22xsndawfcbd78v52sldmmc1lna924y1-Caddyfile.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n9p7iwg8d7yridq14zqv55s2nzy5dn90-Caddyfile-formatted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/74nqsqzn0r6g4n69v05dn250jb6wcaf1-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1smrxka2kl4v5d4rlgfn45llryrp9als-nixos-system-nixos-23.11.20231117.c757e9b.drv' failed to build

```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@Cleeyv
@ryantm 
@camillemndn 
@SomeoneSerge 
@SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231117.c757e9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268636
