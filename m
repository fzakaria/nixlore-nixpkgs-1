From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kea doesn't provide the client an IP if networkd is enabled
Date: Thu, 01 Aug 2024 23:08:40 +0000
Message-ID: <331630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331630
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using Kea the client machine is assigned an IP in the specified range.

However, when networkd is enabled it does not work as documented.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Use kea without networkd:
```
  services.kea.dhcp4 = {
    enable = true;
    settings = {
      interfaces-config = {
        interfaces = [ "enp5s0f0" ];
        dhcp-socket-type = "raw";
      };
      lease-database = {
        name = "/var/lib/kea/dhcp4.leases";
        persist = true;
        type = "memfile";
      };
      rebind-timer = 2000;
      renew-timer = 1000;
      subnet4 = [
        {
          pools = [
            {
              pool = "192.168.2.100 - 192.168.2.200";
            }
          ];
          subnet = "192.168.2.0/24";
          option-data = [
            {
              name = "routers";
              data = "192.168.2.1";
            }
            {
              name = "domain-name-servers";
              data = "192.168.1.1";
            }
          ];
        }
      ];
      valid-lifetime = 4000;
    };
  };
```
With this config, the client machine is given an IP in the specified range. For example, `192.168.2.103`

However, when networkd is enabled as well:
```
systemd.network.enable = true;
```
Then the client machine ends up with a `169.254.*.*` IP.  I'm not sure what the underlying cause is but it's consistently reproducible.

### Expected behavior

The client machine should get an IP in the specified range whether networkd is enabled or not.

### Notify maintainers

@fpletz @mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20240801.a918b46`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331630
