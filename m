From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soju NixOS module should support ACME
Date: Mon, 04 Nov 2024 01:53:05 +0000
Message-ID: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The soju module doesn't support loading an ACME certificate...

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set
```nix
{ config, lib, ... }:

let
  hostName = "...";
  certDir = config.security.acme.certs.${hostName}.directory;
in
{
  services.soju = {
    tlsCertificate = "${certDir}/fullchain.pem";
    tlsCertificateKey = "${certDir}/key.pem";
    # ...
  };
}

```
2. Activate the connection
3. Soju fails to start, because it does not have permissions to access the TLS cert/key (whose ownership is `acme:nginx`).

### Expected behavior
There should be some endorsed mechanism to get an ACME certificate for the Soju server, ideally without interfering with nginx serving on the same hostname.

### Additional context
As a workaround, I set:
```nix
{ lib, ... }:

let
  hostName = "...";
in
{
  services.nginx.group = "acme";

  systemd.services.soju = {
    requires = [ "acme-finished-${hostName}.target" ];
    after = [ "acme-finished-${hostName}.target" ];
    serviceConfig = {
      DynamicUser = lib.mkForce false;
      User = "soju";
      Group = "soju";
    };
  };

  users = {
    users.soju = {
      isSystemUser = true;
      group = "soju";
      extraGroups = [ "acme" ];
    };
    groups.soju = { };
  };
}
```
I'm not thrilled with this, though...

### Notify maintainers

@malte-v

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 24.05 (Uakari), 24.05.20241009.d51c286`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/19l2iplgd8kw8b1il0sl8wv9cv725w4f-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353554
