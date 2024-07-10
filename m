From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 08:47:03 +0000
Message-ID: <325996.c2219924039@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2219924039
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's cool, I had no idea that it's possible!
```
strace: Process 3919 attached
restart_syscall(<... resuming interrupted read ...>) = 0
poll([{fd=38, events=POLLIN}], 1, 5000) = 1 ([{fd=38, revents=POLLIN}])
accept4(38, NULL, NULL, SOCK_NONBLOCK)  = 39
recvmsg(39, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\20\0\vzone-backup\21\0\0\32\0\21/var/spool/"..., iov_len=262144}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, MSG_DONTWAIT|MSG_NOSIGNAL) = 43
sendmsg(6, {msg_name={sa_family=AF_UNIX, sun_path="/run/systemd/journal/socket"}, msg_namelen=30, msg_iov=[{iov_base="PRIORITY=6", iov_len=10}, {iov_base="\n", iov_len=1}, {iov_base="MESSAGE=info: control, received "..., iov_len=53}, {iov_base="\n", iov_len=1}, {iov_base="SYSLOG_IDENTIFIER=", iov_len=18}, {iov_base="knotd", iov_len=5}, {iov_base="\n", iov_len=1}], msg_iovlen=7, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 89
newfstatat(AT_FDCWD, "/var/spool/backup", {st_mode=S_IFDIR|0755, st_size=0, ...}, 0) = 0
newfstatat(AT_FDCWD, "/var/lib/knot", {st_mode=S_IFDIR|0700, st_size=368, ...}, 0) = 0
newfstatat(AT_FDCWD, "/var/lib/knot/catalog/data.mdb", 0x7ffe52a401a0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/var/lib/knot/journal/data.mdb", {st_mode=S_IFREG|0660, st_size=176128, ...}, 0) = 0
newfstatat(AT_FDCWD, "/var/lib/knot/keys/data.mdb", {st_mode=S_IFREG|0660, st_size=69632, ...}, 0) = 0
mkdir("/var/spool/backup", 0770)        = -1 EEXIST (File exists)
newfstatat(AT_FDCWD, "/var/spool/backup", {st_mode=S_IFDIR|0755, st_size=0, ...}, 0) = 0
newfstatat(AT_FDCWD, "/var/spool/backup/knot_backup.label", 0x7ffe52a40050, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/var/spool/backup/lock.knot_backup", O_RDONLY|O_CREAT|O_EXCL, 0660) = -1 EROFS (Read-only file system)
sendmsg(6, {msg_name={sa_family=AF_UNIX, sun_path="/run/systemd/journal/socket"}, msg_namelen=30, msg_iov=[{iov_base="PRIORITY=3", iov_len=10}, {iov_base="\n", iov_len=1}, {iov_base="MESSAGE=error: backup init faile"..., iov_len=56}, {iov_base="\n", iov_len=1}, {iov_base="SYSLOG_IDENTIFIER=", iov_len=18}, {iov_base="knotd", iov_len=5}, {iov_base="\n", iov_len=1}], msg_iovlen=7, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 92
sendmsg(39, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\20\0\vzone-backup\21\0\0\22\0\24unknown sys"..., iov_len=66}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 66
recvmsg(39, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\0", iov_len=262144}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, MSG_DONTWAIT|MSG_NOSIGNAL) = 1
close(39)                               = 0
poll([{fd=38, events=POLLIN}], 1, 5000) = 0 (Timeout)
poll([{fd=38, events=POLLIN}], 1, 5000^Cstrace: Process 3919 detached

```
So it looks that `knotd` process thinks that directory `/var/spool/backup` is read only.  But it's not of course, and it belongs to `knot:knot` user.
