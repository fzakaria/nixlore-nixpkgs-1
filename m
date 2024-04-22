From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud: `Failed to get an iterator for log entries: Logreader application only supports "file" log_type`
Date: Mon, 22 Apr 2024 13:30:50 +0000
Message-ID: <306003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306003
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nextcloud shows `Failed to get an iterator for log entries: Logreader application only supports "file" log_type` in the admin panel.

### Steps To Reproduce

```
  services.nextcloud = {
    enable = true;
    hostName = "nextcloud.${config.networking.domain}";
    package = pkgs.nextcloud28;
    https = true;
    config = {
      dbtype = "pgsql";
      # Set only once, hence it can be in /run
      adminpassFile = "/etc/nixos/nextcloud-admin-pass.txt";
      # Needed every time.
      dbpassFile = "/etc/nixos/nextcloud-postgres-pass.txt";
    };
  };
```

### Additional context

I upgraded today to nextcloud 28, which is when this message first appeared. with 27, all was fine.

### Notify maintainers

@pks-t 
@Ma27 
@SuperSandro2000 
@dotlambda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.6510.a5e4bbcb4780`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306003
