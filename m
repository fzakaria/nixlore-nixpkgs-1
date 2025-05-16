From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Fri, 16 May 2025 20:32:32 +0000
Message-ID: <402693.c2887626752@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2887626752
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce with that version.

```
     0.000034 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 11
     0.000036 connect(11, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
     0.000047 sendto(11, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
     0.000043 poll([{fd=11, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 0 (Timeout)
     5.004293 close(11)                 = 0
     0.000050 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 11
     0.000048 connect(11, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
     0.000067 sendto(11, "\2\0\0\0\1\0\0\0\5\0\0\0001000\0", 17, MSG_NOSIGNAL, NULL, 0) = 17
     0.000059 poll([{fd=11, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=11, revents=POLLIN|POLLERR|POLLHUP}])
     3.456846 read(11, 0x7fff633f71e0, 36) = -1 ECONNRESET (Connection reset by peer)
     0.000245 close(11)                 = 0
     0.000262 newfstatat(AT_FDCWD, "/etc/nsswitch.conf", {st_mode=S_IFREG|0444, st_size=256, ...}, 0) = 0
     0.000164 newfstatat(AT_FDCWD, "/", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
     0.000106 openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 11
     0.000147 fstat(11, {st_mode=S_IFREG|0444, st_size=256, ...}) = 0
     0.000100 read(11, "passwd:    files systemd\ngroup: "..., 4096) = 256
     0.000114 read(11, "", 4096)        = 0
     0.000077 fstat(11, {st_mode=S_IFREG|0444, st_size=256, ...}) = 0
     0.000081 close(11)                 = 0
     0.000086 openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 11
     0.000098 fstat(11, {st_mode=S_IFREG|0644, st_size=11018, ...}) = 0
     0.000081 lseek(11, 0, SEEK_SET)    = 0
     0.000078 read(11, "root:x:0:0:System administrator:"..., 4096) = 4096
     0.000113 close(11)                 = 0
```

[nscd.log](https://github.com/user-attachments/files/20258913/nscd.log)
