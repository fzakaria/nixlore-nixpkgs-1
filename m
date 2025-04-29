From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Tue, 29 Apr 2025 01:05:54 +0000
Message-ID: <402693.c2837157142@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2837157142
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce this for bash as well. So it likely affects any program using glibc that looks up this info.

```
     0.000047 uname({sysname="Linux", nodename="kevinyoga", ...}) = 0
     0.000060 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
     0.000063 connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
     0.000094 sendto(3, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
     0.000209 poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 0 (Timeout)
     5.005644 close(3)                  = 0
     0.000230 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
     0.000598 connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
     0.000176 sendto(3, "\2\0\0\0\1\0\0\0\5\0\0\0001000\0", 17, MSG_NOSIGNAL, NULL, 0) = 17
     0.000123 poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=3, revents=POLLIN|POLLERR|POLLHUP}])
     4.993978 read(3, 0x7ffd0ff3a0b0, 36) = -1 ECONNRESET (Connection reset by peer)
     0.000770 close(3)                  = 0
     0.000254 newfstatat(AT_FDCWD, "/etc/nsswitch.conf", {st_mode=S_IFREG|0444, st_size=256, ...}, 0) = 0
     0.000459 newfstatat(AT_FDCWD, "/", {st_mode=S_IFDIR|0755, st_size=4096, ...}, 0) = 0
     0.000210 openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
     0.000096 fstat(3, {st_mode=S_IFREG|0444, st_size=256, ...}) = 0
     0.000088 read(3, "passwd:    files systemd\ngroup: "..., 4096) = 256
     0.000095 read(3, "", 4096)         = 0
     0.000057 fstat(3, {st_mode=S_IFREG|0444, st_size=256, ...}) = 0
     0.000093 close(3)                  = 0
     0.000064 openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
     0.000082 fstat(3, {st_mode=S_IFREG|0644, st_size=11018, ...}) = 0
     0.000090 lseek(3, 0, SEEK_SET)     = 0
     0.000060 read(3, "root:x:0:0:System administrator:"..., 4096) = 4096
     0.000077 close(3)                  = 0
```
