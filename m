From: "wueestry" <wueestry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud non-default datadir results in empty configuration directory
Date: Mon, 18 Nov 2024 14:24:42 +0000
Message-ID: <356973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356973
X-GitHub-Login: wueestry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Setting the data and the home directory to a custom directory results in an empty configuration directory at the target location and a "Configuration was not read or initialized correctly, not overwriting custom_location/config/config.php" error when accessing nextcloud via the browser.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable nextcloud `services.nextcloud.enable = true;
2. Set `services.nextcloud.home` and `services.nextcloud.datadir` to a non-default path.
3. Try to launch nextcloud and/or see files in the defined directory if config.php file is present.

## Expected behavior

The same behaviour as with the default `/var/lib/nextcloud` with the config.php file being located in the config directory and therefore being able to login to the service.

## Screenshots

![2024-11-18_15:04:34](https://github.com/user-attachments/assets/cfa14936-fd5c-4c4e-9cca-feadba467a49)


## Additional context

My full configuration would be the following one. Perhaps I just have something completely wrong with the config itself.

```
    sops.secrets.nextcloud-admin = {
      owner = "nextcloud";
      group = "nextcloud";
    };

    services.nextcloud = {
      enable = true;
      configureRedis = true;
      package = pkgs.nextcloud29;
      hostName = "apollo.nextcloud.home";
      home = "/mnt/storage/nextcloud";
      datadir = "/mnt/storage/nextcloud";
      database.createLocally = true;
      extraAppsEnable = true;
      autoUpdateApps.enable = true;

      config = {
        dbtype = "pgsql";
        adminpassFile = config.sops.secrets.nextcloud-admin.path;
        adminuser = "admin";
      };
    };

    services.nginx.virtualHosts.${config.services.nextcloud.hostName}.listen = [
      {
        addr = "0.0.0.0";
        port = 8081;
      }
    ];
```

Only setting the datadir to the custom path results in the nextcloud folder being owned by `root:root` and results in the same behaviour with the config.php file not being created correctly.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.20241107.83fb6c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/l2v78vdd33hvyyy33w9zih2ss60k2yms-source`

## Notify maintainers

@Ma27 @onny 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356973
