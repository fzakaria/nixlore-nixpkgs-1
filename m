From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `extraPolicies` doesn't work on firefox-devedition-bin
Date: Mon, 06 Nov 2023 05:13:30 +0000
Message-ID: <265779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265779
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`firefox-devedition-bin` doesn't read the generated `policy.json` file that `firefox-devedition` and `firefox-bin` both successfully read.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build --expr 'with import <nixpkgs> {}; firefox-devedition.override { extraPolicies.DisableTelemetry = true; }'`
2. run `result/bin/firefox`
3. go to `about:policies` and notice that DisableTelemetry is set
4. `nix-build --expr 'with import <nixpkgs> {}; firefox-bin.override { extraPolicies.DisableTelemetry = true; }'`
5. run `result/bin/firefox`
6. go to `about:policies` and notice that DisableTelemetry is set
7. `nix-build --expr 'with import <nixpkgs> {}; firefox-devedition-bin.override { extraPolicies.DisableTelemetry = true; }'`
8. run `result/bin/firefox-developer-edition`
9. go to `about:policies`... uh oh

### Expected behavior

`extraPolicies` should work consistently across Firefox packages.

### Notify maintainers

@taku0 @lovesegfault

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.15-xanmod1, NixOS, 23.05 (Stoat), 23.05.4335.898cb2064b6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(ryan): `"home-manager-23.05.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265779
