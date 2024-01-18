From: "mossholderm" <mossholderm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net-SNMP's net-snmp-create-v3-user utility for creating SNMP v3 user accounts does not function due to the definition of datadir
Date: Thu, 18 Jan 2024 17:43:20 +0000
Message-ID: <281832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281832
X-GitHub-Login: mossholderm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Net-SNMP allows administrators to create SNMP v3 users vi a CLI tool named net-snmp-create-v3-user (really just a bash script). However, the build configuration is using the default setting for the "datadir" variable (defined in the configure phase), which results in the script attempting to put the users into the nix store.

### Steps To Reproduce
Steps to reproduce the behavior:
1. net-snmp-create-v3-user -A testpassword -X testpassword test
OUTPUT:
adding the following line to /var/lib/net-snmp/snmpd.conf:
   createUser test MD5 "testpassword" DES "testpassword"
adding the following line to /nix/store/86amblrk3k5d9d2lag5swl96p4vcnzry-net-snmp-5.9.4/share/snmp/snmpd.conf:
   rwuser test
touch: cannot touch '/nix/store/86amblrk3k5d9d2lag5swl96p4vcnzry-net-snmp-5.9.4/share/snmp/snmpd.conf': Read-only file system

### Expected behavior
The "adding the following line to ..." part adds the line to something not in the nix store, preferably /etc/snmp/snmpd.conf

### Additional context
 The environment I am creating is based on the nix script below, imported into configuration.nix. The /etc/snmp/snmpd.conf is not fully functional yet, as I haven't been able to test the SNMP users.
```
{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    net-snmp                                                                                                                             
  ];     

  systemd.services.snmpd = {
    enable           = true;
    wantedBy         = [ "multi-user.target" ];
    description      = "Net-SNMP daemon";
    after            = [ "network.target" ];
    restartIfChanged = true;
    serviceConfig = {
      User         = "root";
      Group        = "root";
      Restart      = "always";
      ExecStart    = "${pkgs.net-snmp}/bin/snmpd -Le -f -c /etc/snmp/snmpd.conf";
      ExecStartPre = "${pkgs.net-snmp}/bin/net-snmp-create-v3-user -a testpassword -x testpassword testuser";
    };
  };

  
  environment.etc."snmp/snmpd.conf".text = lib.mkForce ''                                                                                  
view    systemview    included   .1.3.6.1.2.1.1
view    systemview    included   .1.3.6.1.2.1.25.1.1
rouser myuser priv .1
access  notConfigGroup ""      any       noauth    exact  systemview none none
syslocation [redacted]
syscontact Root <root@[redacted]>
dontLogTCPWrappersConnects yes
#  '';  

  systemd.tmpfiles.rules = [
    "d /etc/snmp         0644 root root -"
    "d /var/lib/net-snmp 0600 root root -"
  ];

}

```
### Notify maintainers

@r-ryantm  ?

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2728.6723fa4e4f1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281832
