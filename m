From: "dschanoeh" <dschanoeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: Missing forward rules for custom bridge network
Date: Tue, 17 Jun 2025 20:01:32 +0000
Message-ID: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641
X-GitHub-Login: dschanoeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have a custom docker bridge interface created with
```
docker network create --ipv6 --subnet fda3:e693:8526::/64 intranet_v6
```
through which I expose docker containers to the local network of the host.
This was working fine with 24.11 but after an upgrade to 25.05, access from the local network to the containers isn't possible anymore.
Comparing ip6tables output, I found that in 24.11, the following rules were added for the corresponding bridge interface:
```
-A FORWARD -o br-4f7ccc832f42 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A FORWARD -o br-4f7ccc832f42 -j DOCKER
-A FORWARD -i br-4f7ccc832f42 ! -o br-4f7ccc832f42 -j ACCEPT
-A FORWARD -i br-4f7ccc832f42 -o br-4f7ccc832f42 -j ACCEPT
```
In 25.05, these are missing. Manually adding them (or reverting back to 24.11) restores the access.

### Steps to reproduce

Docker configuration:
```nix
virtualisation.docker = {
  enable = true;
  enableOnBoot = true;
  autoPrune.enable = true;
  liveRestore = false;
  logDriver = "journald";
  daemon.settings = {
    "ipv6" = true;
    "fixed-cidr-v6" = "fd51:d795:0::/64";
    "experimental" = true;
    "ip6tables" = true;
    "dns" = [
       "192.168.0.251"
    ];
  };
};
```
Firewall configuration:
```nix
networking.firewall = {
  allowedTCPPorts = [ 1883 1313 ];
  allowedUDPPorts = [  ];
  interfaces = {
    "eth0" = {
      allowedTCPPorts = [ 22 80 443 ];
    };
  };
};
```
Docker compose
```yaml
services:
  traefik:
    image: 'traefik:v3.3'
    container_name: 'traefik'
    restart: 'unless-stopped'
    ports:
      - '443:443'
      - '80:80'
    networks:
      - intranet_v6
networks:
  intranet_v6:
    external: true
```

### Expected behaviour

Access to the container via exposed ports on bridge should be possible

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250617.b1a13f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/h9mvxn0vp0ahjavd42xvy5wrchvjx4jv-source`

### Notify maintainers

@offlinehacker @vdemeester @periklis @teutat3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417641
