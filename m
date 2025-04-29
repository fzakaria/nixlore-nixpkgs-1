From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Tue, 29 Apr 2025 19:52:30 +0000
Message-ID: <402693.c2840078062@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2840078062
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears that something in regular nscd can also hang on the network despite me not having any sort of network users or similar. However it handles this a lot better, only hanging for 1.4s.

```
     0.000054 getppid()                 = 20946
     0.000026 getpid()                  = 20948
     0.000025 getuid()                  = 1000
     0.000036 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 11
     0.000238 connect(11, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
     0.000213 sendto(11, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
     0.000143 poll([{fd=11, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=11, revents=POLLIN|POLLHUP}])
     1.369531 recvmsg(11, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="passwd\0", iov_len=7}, {iov_base="\310O\3\0\0\0\0\0", iov_len=8}], msg_iovlen=2, msg_control=[{cmsg_len=20, cmsg_level=SOL_SOCKET, cmsg_type=SCM_RIGHTS, cmsg_data=[12]}], msg_controllen=20, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 15
     0.000373 mmap(NULL, 217032, PROT_READ, MAP_SHARED, 12, 0) = 0x7f13f787a000
     0.000137 close(12)                 = 0
     0.000049 close(11)                 = 0
```
