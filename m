From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Wed, 14 May 2025 12:54:33 +0000
Message-ID: <402693.c2880145166@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2880145166
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've been trying to investigate that on my system. I've added some timing informations to nsncd on this branch: https://github.com/picnoir/nsncd/tree/pic/handler-timings


Opening a new zsh shell, nsncd does not seem to hang:

```
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG handling request, request: Request { ty: GETFDPW, key: [112, 97, 115, 115, 119, 100, 0] }, request_type: GETFDPW, thread: worker_2
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG received GETFD* request, ignoring, request_type: GETFDPW, thread: worker_2
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG request handled, elapsed: 5.59µs, request_type: GETFDPW, thread: worker_2
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG accepted connection, stream: UnixStream { fd: FileDesc(OwnedFd { fd: 5 }), local: "/var/run/nscd/socket" (pathname), peer: (unnamed) }, thread: worker_3
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG handling request, request: Request { ty: GETPWBYUID, key: [49, 48, 48, 48, 0] }, request_type: GETPWBYUID, thread: worker_3
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG got user, user: Some(User { name: "ninjatrappeur", passwd: "x", uid: Uid(1000), gid: Gid(100), gecos: "ninjatrappeur", dir: "/home/ninjatrappeur", shell: "/run/current-system/sw/bin/zsh" }), request_type: GETPWBYUID, thread: worker_3
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.326 DEBG request handled, elapsed: 125.138µs, request_type: GETPWBYUID, thread: worker_3
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.330 DEBG accepted connection, stream: UnixStream { fd: FileDesc(OwnedFd { fd: 4 }), local: "/var/run/nscd/socket" (pathname), peer: (unnamed) }, thread: worker_4
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.330 DEBG handling request, request: Request { ty: GETPWBYUID, key: [] }, request_type: GETPWBYUID, thread: worker_4
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.330 DEBG got user, user: Some(User { name: "ninjatrappeur", passwd: "x", uid: Uid(1000), gid: Gid(100), gecos: "ninjatrappeur", dir: "/home/ninjatrappeur", shell: "/run/current-system/sw/bin/zsh" }), request_type: GETPWBYUID, thread: worker_4
mai 14 14:41:36 framework nsncd[310397]: May 14 12:41:36.330 DEBG request handled, elapsed: 77.796µs, request_type: GETPWBYUID, thread: worker_4
```

getfdpw is resolved quite fast (5µs). I tried opening that quite a few time without much variance.

My nssswitch is as boring as yours:

```
passwd:    files systemd
group:     files [success=merge] systemd
shadow:    files
sudoers:   files

hosts:     mymachines resolve [!UNAVAIL=return] files myhostname dns
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```

I tried disconnecting my computer from the network. I don't see much variance in the timings aside from the getai/gethostbyname requests who now seem to timeout after ~2ms.

I did not manage to reproduce the 5s hang on the zsh side either despite many attempts. Network available or not. :(
