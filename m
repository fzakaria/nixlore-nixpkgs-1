From: "miraz12" <miraz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 09:09:43 +0000
Message-ID: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921
X-GitHub-Login: miraz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run wyoming-satellite service it fails to start due to `.wyoming-satellite-wrapped` reporting s`yntax error near unexpected token lambda` in the following way:
```
Sep 23 10:21:13 nixpi4 systemd-timesyncd[688]: Network configuration changed, trying to establish connection.
Sep 23 10:21:13 nixpi4 systemd-timesyncd[688]: Contacted time server 85.24.237.71:123 (2.nixos.pool.ntp.org).
Sep 23 10:21:13 nixpi4 wyoming-satellite-start[1969]: /nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/.wyoming-satellite-wrapped: /nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/wyoming-satellite: line 3: syntax error near unexpected token `lambda'
Sep 23 10:21:13 nixpi4 wyoming-satellite-start[1969]: /nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/.wyoming-satellite-wrapped: /nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/wyoming-satellite: line 3: `import sys;import site;import functools;sys.argv[0] = '/nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/wyoming-satellite';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/lib/python3.12/site-packages','/nix/store/x8f1kjmiqchgjgb7y3bqdv5v91739a73-python3.12-pyring-buffer-1.0.0/lib/python3.12/site-packages','/nix/store/5hdmy5m19ipg4nkvp4wn8vkcal3rp65h-python3.12-wyoming-1.5.4/lib/python3.12/site-packages','/nix/store/m6dff33fbs89718rvp1lyiv7brhjqpnz-python3.12-zeroconf-0.133.0/lib/python3.12/site-packages','/nix/store/c9dlc971dzbd7n1m0xpjgbivaj9wkh2y-python3.12-ifaddr-0.2.0/lib/python3.12/site-packages','/nix/store/1zqq5dlb2d6z3l4d7yfpi5bdyxnqpy8n-python3.12-webrtc-noise-gain-1.2.4/lib/python3.12/site-packages'], site._init_pathinfo());'
```
### Steps To Reproduce
1. Setup service with unstable pkg version (main one is broken)
```nix
wyoming.satellite = {
  enable = true;
  user = "root";
  name = "Living-room";
  vad.enable = false;
  package = pkgs-unstable.wyoming-satellite;
};
```
2. Rebuild and check logs

### Expected behavior
The service starts wyoming-satellite successfully.

### Additional context
Manually running the file with python works without problem so it seems like the service is the issue.

I would be open to look at it myself more but I'm unsure in which end do pull.
### Notify maintainers
@mweinelt

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.20240920.944b2ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05.4639.6f6c45b5134a"`
 - nixpkgs: `/nix/store/mvz96grv31nxq69ldw5a5pn2qh1s6ca6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343921
