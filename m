From: "Quince-Pie" <Quince-Pie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbackup-server: init at 2.5.33; nixos/urbackup: init module
Date: Sat, 18 Jan 2025 22:27:29 +0000
Message-ID: <374743.c2600208990@nixpkgs.nixlore.dev>
In-Reply-To: <374743@nixpkgs.nixlore.dev>
References: <374743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374743#issuecomment-2600208990
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some permissions issues by looking at the trace:
```
openat(AT_FDCWD, "urbackup/backup_server.db", O_RDONLY) = -1 EACCES (Permission denied)
brk(0x207fe000)                         = 0x207fe000
brk(0x207fa000)                         = 0x207fa000
brk(0x20824000)                         = 0x20824000
openat(AT_FDCWD, "urbackup/backup_server.db", O_WRONLY|O_CREAT|O_TRUNC, 0666) = -1 EACCES (Permission denied)
brk(0x207f2000)                         = 0x207f2000
getcwd("/var/lib", 4096)                = 9
newfstatat(AT_FDCWD, "/var", {st_mode=S_IFDIR|0755, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/var/lib", {st_mode=S_IFDIR|0755, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/var/lib/urbackup", {st_mode=S_IFLNK|0777, st_size=16, ...}, AT_SYMLINK_NOFOLLOW) = 0
readlink("/var/lib/urbackup", "private/urbackup", 4096) = 16
newfstatat(AT_FDCWD, "/var/lib/private", {st_mode=S_IFDIR|0700, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/var/lib/private/urbackup", 0x7ffc7b1f2040, AT_SYMLINK_NOFOLLOW) = -1 EACCES (Permission denied)
```

Trying to make a  wrapper using systemd-run, but running into the same issue. (but weirdly disappears when using strace on it, so perhaps some setuid issues since urbackupsrv tries to to change the uid)

reference
```
  urbackupsrvWrapper = pkgs.writeShellScriptBin "urbackupsrv-admin" ''
    exec systemd-run \
      --pipe \
      --pty \
      --wait \
      --collect \
      --property=DynamicUser=yes \
      --property=User=${cfg.user} \
      --property=Group=urbackup \
      --service-type=exec \
      -- \
      ${cfg.package}/bin/urbackupsrv "$@"
  '';
```


UPDATE:

trying out the same logic as https://github.com/NixOS/nixpkgs/blob/eb39cec6e0ce686a97ca98f783bb8e4fb619d628/nixos/modules/services/web-apps/photoprism.nix#L18-L25

seems to allow urbackupsrv to behave properly. One problem, though, is that some commands such as `urbackup defrag-database` requires the service to be off. Which then breaks the wrapper due to no pid/uid 



UPDATE 2:

Since the service status and the commands for urbackupsrv are mutually exclusive, adding the same StateDirectory to the systemd-run wrapper should not cause any problem.
