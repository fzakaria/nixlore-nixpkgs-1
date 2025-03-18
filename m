From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/proxmoxLXC: Network settings not fully respected
Date: Tue, 18 Mar 2025 11:11:04 +0000
Message-ID: <390932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390932
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When I use this `configuration.nix` I have trouble with the network:
```nix
{ config, modulesPath, pkgs, lib, ... }:

{
  imports = [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
  ];

  proxmoxLXC = {
    enable = true;
    manageNetwork = false;
    privileged = false;
    manageHostName = false;
  };
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "de_DE.UTF-8";
  programs.vim.defaultEditor = true;
  programs.vim.enable = true;
  programs.nano.enable = false;
  system.stateVersion = "24.11";

  services.openssh = {
    enable = true;
    settings = {
        PermitRootLogin = "prohibit-password";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitEmptyPasswords = "no";
        PubkeyAuthentication = "yes";
    };
  };

  networking = {
    enableIPv6 = false;
    timeServers = [ "hostNameHere" ];
    firewall = {
      allowedTCPPorts = [];
      allowedUDPPorts = [];
    };
  };

  environment = {
    defaultPackages = [];
    systemPackages = [
      pkgs.vim
      pkgs.dnsutils
    ];
  };
}
```
I would assume that:
- The nameserver(s) is set to the setting in Proxmox
- DHCP is disabled
- The domain is set to the setting in Proxmox (also the var `config.networking.domain`)
- The hostname is set to the setting in Proxmox (also the var `config.networking.hostName`)
- That systemd-networkd is used (like mentioned [here](https://github.com/NixOS/nixpkgs/blob/be401f742b1939039066fad0aa4940e84a8ee8a9/nixos/modules/virtualisation/proxmox-lxc.nix#L33C21-L33C37)

What is really done:
- The nameserver(s) are not respected, cloudflare and google nameservers are set even if the default from `services.resolved.fallbackDns` is empty:
    ``` shell
    [root@vestaPrometheus:~]# resolvectl status
    Global
               Protocols: +LLMNR +mDNS -DNSOverTLS DNSSEC=no/unsupported
        resolv.conf mode: stub
      Current DNS Server: 1.1.1.1#cloudflare-dns.com
    Fallback DNS Servers: 1.1.1.1#cloudflare-dns.com 8.8.8.8#dns.google 1.0.0.1#cloudflare-dns.com 8.8.4.4#dns.google 2606:4700:4700::1111#cloudflare-dns.com 2001:4860:4860::8888#dns.google 2606:4700:4700::1001#cloudflare-dns.com
                          2001:4860:4860::8844#dns.google
    
    Link 2 (eth0)
        Current Scopes: LLMNR/IPv4 LLMNR/IPv6
             Protocols: -DefaultRoute +LLMNR -mDNS -DNSOverTLS DNSSEC=no/unsupported
    ```
    ```shell
    [root@host:~]# ping google.de
    PING google.de (142.250.180.67) 56(84) Bytes an Daten.
    64 Bytes von ber07s03-in-f3.1e100.net (142.250.180.67): icmp_seq=1 ttl=113 Zeit=16.4 ms
    64 Bytes von ber07s03-in-f3.1e100.net (142.250.180.67): icmp_seq=2 ttl=113 Zeit=17.6 ms
    64 Bytes von ber07s03-in-f3.1e100.net (142.250.180.67): icmp_seq=3 ttl=113 Zeit=22.3 ms
    64 Bytes von ber07s03-in-f3.1e100.net (142.250.180.67): icmp_seq=4 ttl=113 Zeit=22.1 ms
    64 Bytes von ber07s03-in-f3.1e100.net (142.250.180.67): icmp_seq=5 ttl=113 Zeit=18.7 ms
    64 Bytes von ber07s03-in-f3.1e100.net (142.250.180.67): icmp_seq=6 ttl=113 Zeit=22.0 ms
    ^C
    --- google.de Ping-Statistiken ---
    6 Pakete übertragen, 6 empfangen, 0% packet loss, time 5006ms
    rtt min/avg/max/mdev = 16.408/19.842/22.310/2.367 ms
    
    [root@host:~]# ping otherInternalHost
    ping: otherInternalHost: Name or service not known
    ```
    But a nameser is set upstream:
    container: 
    ![Image](https://github.com/user-attachments/assets/741096b0-7214-41db-ac0c-fa88b97fd0d2)
    Proxmox node:
    ![Image](https://github.com/user-attachments/assets/eba9b752-d7a1-46d2-ac88-e0248f033a3c)

- systemd-networkd is not used, the service is not running:
    ```shell
    [root@host:~]# systemctl status systemd-netwokd
    Unit systemd-netwokd.service could not be found.
    ```
- DHCP is disabeld (see `/etc/systemd/network/eth0.network`)
- The domain is not set (not in the system nor the var)
- The hostname is set but the var is empty

### Steps to reproduce

Create a new LCX container with the config above.

### Expected behaviour

The Proxmox network settings like nameserver and searchdomain (domain) should be respected. Also the vars should be set (to use this in the configuration, if possible.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```shell
[root@host:~]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux
copying path '/nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-8-pve, NixOS, 24.11 (Vicuna), 24.11.715729.a1185f4064c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

I don't know who maintains that, the [file](https://github.com/NixOS/nixpkgs/blob/be401f742b1939039066fad0aa4940e84a8ee8a9/nixos/modules/virtualisation/proxmox-lxc.nix) is empty and [documentation is not there](https://github.com/NixOS/nixpkgs/issues/390908).

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390932
