From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient multiple zone support
Date: Thu, 07 Nov 2024 01:15:22 +0000
Message-ID: <354117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354117
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Support multiple zones in configuration syntax when wanting to update more the one domain.
currently with protocol=cloudflare I am only able to pass one zone and update supdomains under that only.

### Steps To Reproduce
Steps to reproduce the behavior:
```
  services.ddclient = {
    enable = true;
    passwordFile = config.sops.secrets.cloudflare-token.path;
    protocol = "cloudflare";
    interval = "5min";
    # use = "web, web=api4.ipify.org?format=txt";
    zone = "example.net";
    domains = [
      "example.net"
    ]
```
### Expected behavior
```
  services.ddclient = {
    enable = true;
    passwordFile = config.sops.secrets.cloudflare-token.path;
    protocol = "cloudflare";
    interval = "5min";
    # use = "web, web=api4.ipify.org?format=txt";
    zone1 = "example1.net";
    zone2 = "example2.net";
    zoneX
    domains_zone1 = [
     "www.example.net"
    ]
    domains_zone2 = [
     "www.example2.net"
    ]
```
### Notify maintainers
@bjornfor @jmir1
### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.05 (Uakari), 24.05.20241024.00c24c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/jnm658mfksy5njjsi4x431i0vph6csgz-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354117
