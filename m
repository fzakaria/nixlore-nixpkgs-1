From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lokinet useLocally messes up DNS
Date: Tue, 19 Dec 2023 21:41:18 +0000
Message-ID: <275512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275512
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When Lokinet is used Locally, it overrides other DNS servers. I have OpenNic servers set in `networking.nameservers`, and this causes them to stop resolving.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set OpenNic DNS `networking.nameservers = [ "138.197.140.189" ];`
2.  Enable Lokinet with useLocally.
```
services.lokinet = {
    enable = true;
    package = n269920.lokinet; # Package from https://github.com/NixOS/nixpkgs/issues/270515#issuecomment-1828807141
    useLocally = true;
```
3. Rebuild + Reboot
3. Browse the url http://grep.geek and it will fail.

### Expected behavior
Expect to be able to resolve addresses in Loki, OpenNic, and Clearnet. I'm a beginner at networking, but I would think that the `resolv.conf` should keep the addresses from `networking.nameservers`, and place the Lokinet resolver `127.3.2.1` below them.

### Additional ###
Applying this seems to make no difference:

    services.lokinet.settings.dns.upstream = config.networking.nameservers;
    # Still cannot resolve OpenNic servers.

### Notify maintainers
@tobim @fabaff @r-ryantm @wyndon @Mindavi @h7x4 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231215.40c3c94`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275512
