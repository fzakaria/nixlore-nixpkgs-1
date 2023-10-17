From: "felixsanz" <felixsanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-web enabled via service.* options doesn't seem to work
Date: Tue, 17 Oct 2023 03:07:02 +0000
Message-ID: <261548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261548
X-GitHub-Login: felixsanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

calibre-web doesn't start:

> [2023-10-17 05:00:28,500]  WARN {cps.config_sql:350} Log path None not valid, falling back to default
> [2023-10-17 05:00:28,501]  WARN {cps.config_sql:385} invalidating configuration

In fact i get this just by executing manually the `ExecStartPre` directive:

```
sudo -u calibre-web __RUN_MIGRATIONS_AND_EXIT=1 /nix/store/8a8rj9p7fjfkb2sqic29yqvdyysm0a24-calibre-web-0.6.20/bin/calibre-web -p /var/lib/calibre-web/app.db -g /var/lib/calibre-web/gdrive.db
```

Permissions are fine.

```
❯ ls -la /var/lib/calibre-web                                        
.rw-r--r--   44 calibre-web 17 oct 04:54 .key
.rw-r--r-- 115k calibre-web 17 oct 04:55 app.db
.rw-r--r--  25k calibre-web 17 oct 04:55 gdrive.db
```

### Steps To Reproduce

```nix
  services.calibre-web = {
    enable = true;
    listen = {
      ip = "0.0.0.0";
      port = 8110;
    };
    options = {
      enableBookUploading = true;
      calibreLibrary = "/home/xxx/calibre";
    };
  };
}
```

### Expected behavior
Service should start

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@pborzenkov

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-zen1, NixOS, 23.11 (Tapir), 23.11.20231001.fdd898f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261548
