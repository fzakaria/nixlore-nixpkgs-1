From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Borgbackup timer doesn't depend on network-online.target
Date: Sun, 21 Jan 2024 16:39:32 +0000
Message-ID: <282640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282640
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On unstable, Borgbackup jobs created with `persistentTimer` fail to build because they don't depend on network-online.target.

### Steps To Reproduce

When adding a borgbackup job to configuration.nix with `persistentTimer`

``` 
 services.borgbackup.jobs.home-danbst = {
    paths = "/home/danbst";
    encryption.mode = "none";
    environment.BORG_RSH = "ssh -i /home/danbst/.ssh/id_ed25519";
    repo = "ssh://user@example.com:23/path/to/backups-dir/home-danbst";
    compression = "auto,zstd";
    startAt = "daily";
    persistentTimer = true;
  };
```

It throws the following error on `nixos-rebuild switch`:

```
borgbackup-job-home-danbst.timer is ordered after 'network-online.target' but doesn't depend on it
```

### Additional context

I think this bug was introduced when this PR was merged:

https://github.com/NixOS/nixpkgs/pull/258680

The solution might be as simple as adding `after = [ "network-online.target" ];` when `persistentTimer` is true here?

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/borgbackup.nix#L125

### Notify maintainers

@globin 
@dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282640
