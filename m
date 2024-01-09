From: "caplod" <caplod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysqlBackup cannot backup database where the name contains a dot
Date: Tue, 09 Jan 2024 13:11:57 +0000
Message-ID: <279825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279825
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I usually name my databases the same as the website. for example   test.de 

If I enable mysqlbackup service then mysql doesnt start anymore.


### Steps To Reproduce
```
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
    ensureDatabases = [ "test.de" ];
  };
  services.mysqlBackup = {
    enable = true;
    databases = config.services.mysql.ensureDatabases;
  };
```

### Expected behavior
mysql and mysqlbackup should start

### Additional context
I tracked the problem to the part where mysqlbackup set the permission for the database.

see https://github.com/NixOS/nixpkgs/pull/275594


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240105.c1be43e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(stefan): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279825
