From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flaresolverr package and module do not work
Date: Tue, 06 Aug 2024 17:57:30 +0000
Message-ID: <332776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332776
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The new flaresolverr package and module do not work. Flaresolverr never starts listening on its port.

Also, the test included with that package hangs. As far as I can understand, ofborg timed out running it in the original pr #324894, and running `nix-build -A nixosTests.flaresolverr` on current nixpkgs hangs after
```
machine # [   24.880934] flaresolverr[821]: 2024-08-06 17:44:20 INFO     Platform: Linux-6.6.44-x86_64-with-glibc2.39
machine # [   24.882897] flaresolverr[821]: 2024-08-06 17:44:20 INFO     Chrome / Chromium path: /nix/store/i3jc1r0mqpk9pr4y7qsvsdxb3y6c819x-chromium-127.0.6533.88/bin/chromium
machine # [   26.772615] flaresolverr[821]: 2024-08-06 17:44:22 INFO     Chrome / Chromium major version: 127
machine # [   26.774883] flaresolverr[821]: 2024-08-06 17:44:22 INFO     Launching web browser...
```
As `machine.wait_for_open_port(8888)` in the test never succeeds.

So it seems that the test was written, but not actually run before merging...

### Steps To Reproduce
Steps to reproduce the behavior:

1. Add to `configuration.nix`:
```nix
      services.flaresolverr.enable = true;
```
2. Run
```console
> curl --fail https://localhost:8191/v1                                                
curl: (7) Failed to connect to localhost port 8191 after 0 ms: Couldn't connect to server
```
Alternatively, run `nix-build -A nixosTests.flaresolverr` on current nixpkgs.

### Expected behavior
Flaresolverr listening on port 8191, solving captchas.

### Notify maintainers

@paveloom @K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"                                        
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240802.d049530`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332776
