From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Tue, 29 Apr 2025 19:24:48 +0000
Message-ID: <402693.c2839997919@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2839997919
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to reproduce with `services.nscd.enableNsncd = false` and haven't managed. Due to the sparaodic nature I can't be sure but it seems very likely that it is specific to `nsncd`.

Here is a trace from zsh on glibc nscd.

```
     0.000077 getppid()                 = 6504
     0.000037 getpid()                  = 6506
     0.000038 getuid()                  = 1000
     0.000053 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 11
     0.000061 connect(11, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
     0.000091 sendto(11, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
     0.000078 poll([{fd=11, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=11, revents=POLLIN|POLLHUP}])
     0.000317 recvmsg(11, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="passwd\0", iov_len=7}, {iov_base="\310O\3\0\0\0\0\0", iov_len=8}], msg_iovlen=2, msg_control=[{cmsg_len=20, cmsg_level=SOL_SOCKET, cmsg_type=SCM_RIGHTS, cmsg_data=[12]}], msg_controllen=20, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 15
     0.000247 mmap(NULL, 217032, PROT_READ, MAP_SHARED, 12, 0) = 0x7f3d09c5c000
     0.000139 close(12)                 = 0
     0.000035 close(11)                 = 0
```

You can see that it returns actual data and sockets rather than just nulls or hanging.
