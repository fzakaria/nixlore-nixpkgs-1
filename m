From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: barman: file errors
Date: Sat, 05 Jul 2025 07:50:30 +0000
Message-ID: <422635.c3038405486@nixpkgs.nixlore.dev>
In-Reply-To: <422635@nixpkgs.nixlore.dev>
References: <422635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422635#issuecomment-3038405486
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed back to using root to see if that worked.

Commands didn't initially throw the error until some WAL's were created and backup made.  after that the error kept coming back.

not sure if a strace helps.

```
openat(AT_FDCWD, "/root/backups/db0/base", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
newfstatat(AT_FDCWD, "/root/backups/db0/base/20250705T174948/backup.info", 0x7fffa63e33a0, AT_SYMLINK_NOFOLLOW) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/root/backups/db0/meta", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
openat(AT_FDCWD, "/root/backups/db0/meta/20250705T174948-backup.info", O_RDONLY|O_CLOEXEC) = 4
newfstatat(AT_FDCWD, "/root/backups/db0/base/20250705T174948/pgdata", 0x7fffa63e32f0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/output.py", {st_mode=S_IFREG|0444, st_size=85364, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/output.py", {st_mode=S_IFREG|0444, st_size=85364, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/server.py", {st_mode=S_IFREG|0444, st_size=198319, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/cli.py", {st_mode=S_IFREG|0444, st_size=86248, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/cli.py", {st_mode=S_IFREG|0444, st_size=86248, ...}, 0) = 0
newfstatat(AT_FDCWD, "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/bin/.barman-wrapped", {st_mode=S_IFREG|0555, st_size=8902, ...}, 0) = 0
openat(AT_FDCWD, "/root/backups/.db0-20250705T174948.lock", O_RDWR|O_CREAT|O_CLOEXEC, 0600) = 4
newfstatat(AT_FDCWD, "/root/backups/db0/wals", {st_mode=S_IFDIR|0777, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/root/backups/db0/wals", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 5
newfstatat(AT_FDCWD, "/root/backups/db0/wals/db0-xlog.db", {st_mode=S_IFREG|0777, st_size=110, ...}, 0) = 0
newfstatat(AT_FDCWD, "/root/backups/db0/wals/0000000200000014", {st_mode=S_IFDIR|0777, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/root/backups/db0/wals/0000000200000014", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 5
newfstatat(AT_FDCWD, "/root/backups/db0/wals/0000000200000014/0000000200000014000000EE", {st_mode=S_IFREG|0777, st_size=238561, ...}, 0) = 0
newfstatat(AT_FDCWD, "/root/backups/db0/wals/0000000200000014/0000000200000014000000EE", {st_mode=S_IFREG|0777, st_size=238561, ...}, 0) = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=1708257, si_uid=0, si_status=255, si_utime=0, si_stime=0} ---
EXCEPTION: [Errno 2] No such file or directory: 'file'
See log file for more details.
