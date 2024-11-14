From: "muradbu" <muradbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kanidm: set `BindPaths` when `home_mount_prefix` is set
Date: Thu, 14 Nov 2024 23:05:31 +0000
Message-ID: <356028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356028
X-GitHub-Login: muradbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

As described in https://github.com/kanidm/kanidm/issues/3214, when `home_mount_prefix` is set, kanidm-unixd-tasks fails to run due to a missing bind mount.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Setup a kanidm client where `home_mount_prefix` is set to a non-standard path, so anything other than /home
```nix
{
  systemd.services.kanidm-unixd-tasks.serviceConfig.ReadWritePaths = "/home /var/run/kanidm-unixd /custompath";
  services.kanidm = {
    enablePam = true;
    clientSettings = {
      uri = "https://example.com";
    };
    unixSettings = {
      default_shell = "${pkgs.bashInteractive}/bin/bash";
      uid_attr_map = "name";
      gid_attr_map = "name";
      home_alias = "name";
      home_attr = "uuid";
      home_mount_prefix = "/custompath/";
      home_prefix = "/home/";
      pam_allowed_login_groups = [ "pamgroup" ];
    };
  };
}
```
2. Rebuild and view logs: `journalctl -eu kanidm-unixd-tasks`

## Expected behavior

kanidm-unixd-tasks should start successfully when `home_mount_prefix` is set

## Screenshots

## Additional context

Adding the bind mount yourself fixes the problem: `systemd.services.kanidm-unixd-tasks.serviceConfig.BindPaths = "/custompath";`

But it'd be nice if the bind mount was added by the module automatically when `home_mount_prefix` is set.

## Metadata

## Notify maintainers
@Flakebi
@oddlama

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356028
