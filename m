From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rke2: failing tests not noticed by ofborg
Date: Sun, 28 Jul 2024 12:52:49 +0000
Message-ID: <330638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330638
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I think all RKE2 tests are failing, but this isn't noticed by ofborg as `rke2.passthru.tests` simply inherits `nixosTests.rke2`. If I run any of the existing tests (`single-node` or `multi-node`) locally, they reliably fail due to not being able to download container images during the test.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run any RKE2 test, e.g. `nix-build -A nixosTests.rke2.singleNode.rke2_stable` or `nix-build -A rke2_stable.tests.rke2.singleNode.rke2_stable`

### Expected behavior

The tests succeed.

### Additional context

All tests fail with
```
machine # [    8.457127] rke2[719]: time="2024-07-28T12:32:03Z" level=info msg="Pulling runtime image index.docker.io/rancher/rke2-runtime:v1.28.10-rke2r1"
machine # [    8.869606] rke2[719]: time="2024-07-28T12:32:03Z" level=warning msg="Failed to get image from endpoint: Get \"https://index.docker.io/v2/\": dial tcp: lookup index.docker.io on [::1]:53: read udp [::1]:48232->[::1]:53: read: connection refused"
machine # [    8.872493] rke2[719]: time="2024-07-28T12:32:03Z" level=fatal msg="failed to get runtime image index.docker.io/rancher/rke2-runtime:v1.28.10-rke2r1: all endpoints failed: Get \"https://index.docker.io/v2/\": dial tcp: lookup index.docker.io on [::1]:53: read udp [::1]:48232->[::1]:53: read: connection refused"
machine # [    8.889712] systemd[1]: rke2-server.service: Main process exited, code=exited, status=1/FAILURE
machine # [    8.956105] systemd[1]: rke2-server.service: Failed with result 'exit-code'.
machine # [    8.957229] systemd[1]: Failed to start Rancher Kubernetes Engine v2.
```
I think this hasn't be noticed by ofborg because `passthru.tests` isn't correct. Just running `rke2_stable.tests` succeeds but doesn't actually run any of the tests. This can also be observed when looking at ofborg checks of previous pull requests, e.g. [here](https://github.com/NixOS/nixpkgs/pull/308090/checks?check_run_id=25483307980) and [here](https://github.com/NixOS/nixpkgs/pull/321410/checks?check_run_id=26500727754). The partial log shows that only the RKE2 package itself and the version test have been built. For instance, this looks different when looking at a [k3s ofborg check](https://github.com/NixOS/nixpkgs/pull/309099/checks?check_run_id=24674621517).

Please let me know if I'm doing something completely wrong here, but afaict this cannot work as is.

### Notify maintainers

@zimbatm @stefan-bordei @mogeko

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330638
