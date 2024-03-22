From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Fri, 22 Mar 2024 20:34:15 +0000
Message-ID: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Docker containers don't seem to be able to communicate amongst themselves unless `networking.firewall.enable = false` is set, which is not desirable for obvious reasons. Setting `networking.firewall.trustedInterfaces = [ "docker0" ];` is *not* sufficient.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone e.g. https://github.com/quic-interop/quic-interop-runner
2. Run any test, e.g. `python3 run.py -d -s quic-go -c quic-go -t handshake`
3. Note errors in output: `client  | Downloading files failed: timeout: no recent network activity`, `Test: handshake took 18.309553s, status: TestResult.FAILED`
4. Repeat after switching to `networking.firewall.enable = false`. Note test success.

### Expected behavior
Containers should be able to communicate with each other, allowing tests to pass.

### Notify maintainers

@offlinehacker @vdemeester @periklis @amaxine

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.11 (Tapir), 23.11.750.7c4c20509c43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(ralith): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298165
