From: "ayles" <ayles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd --user fuse umount
Date: Sat, 13 Apr 2024 21:15:51 +0000
Message-ID: <303906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303906
X-GitHub-Login: ayles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to get `rclone` work as an user mount (using home-manager).

And mount works, because `mount` can work without setuid and just calls `fusermount`, and I provide unit with setuid-version of latter, so it works.

Unmount does not work. Systemd is patched to use unwrapped `umount` and it can't work without setuid.

I could just use a service instead of a mount, but that is inconvenient - I won't be able to use systemd automounts, for example. I also assume that on non-nixos systems my config will work just fine.

Is there any motivation why systemd can't use setuid versions of binaries on nixos? I didn't find it in the docs =(

### Additional context

Test config, for the record:
```
  systemd.user = {
    mounts = {
      "home-ayles-google\\x2ddrive" = {
        Unit = {
          After = ["network-online.target"];
        };
        Mount = {
          # Wrappers path for setuid fusermount
          Environment = [ "PATH=/run/wrappers/bin:${lib.makeBinPath [ pkgs.rclone ]}" ];
          Type = "fuse.rclonefs";
          What = "gdrive:";
          Where = "/home/ayles/google-drive";
          Options = lib.strings.concatStringsSep "," [
            "config=/home/ayles/.config/rclone/rclone.conf"
            "cache-dir=/home/ayles/.cache/rclone"
            "user"
            "vv"
          ];
        };
      };
    };
  };
```

### Notify maintainers

@flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303906
