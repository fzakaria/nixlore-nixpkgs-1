From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/samba-wsdd: openFirewall option does not allow multicast traffic
Date: Tue, 07 May 2024 18:53:53 +0000
Message-ID: <309910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309910
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Machines (called "servers" from hereon) running the samba-wsdd modules with openFirewall set to true will announce themselves on the network when wsdd starts up, but will not receive multicasts from scanning Windows machines (called "clients" from hereon). This results in servers only showing up in the Windows Explorer network section when wsdd is (re-)started while the Explorer is open, but not when you open or refresh the Explorer while wsdd is running.

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```nix
services.samba-wsdd = {
  enable = true;
  openFirewall = true;
};
```
2. Rebuild
3. Server will show up on client
4. Hit F5 in the Explorer
5. Server will disappear in Explorer
6. `systemctl stop firewall.service`
7. Hit F5 in Explorer
8. Server will appear in Explorer

### Expected behavior
`services.samba-wsdd.openFirewall` should configure the firewall in a way that does not block any traffic sent or received by the service. I have found this configuration, which works for me*:
*Edit: Because it crashes firewall.service, oops.
```nix
networking.firewall.extraCommands = ''
  iptables -s 224.0.0.0/24 -j nixos-fw-accept
'';
```
~~I don't know whether this is fine security-wise.~~ IPv6 should probably also be configured similarly.

### Notify maintainers

@Izorkin 

### Metadata

```console
$ nix run nixpkgs#nix-info -- -m 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309910
