From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.1 -> 4.1.2
Date: Fri, 08 Mar 2024 16:20:36 +0000
Message-ID: <293787.c1985988561@nixpkgs.nixlore.dev>
In-Reply-To: <293787@nixpkgs.nixlore.dev>
References: <293787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293787#issuecomment-1985988561
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your patience. I failed to run the image built by `singularity.tests.image-hello-cowsay` with this singularity executable on my laptop.

```console
.cache/nixpkgs-review/pr-293787 on  shamrock-dotfiles-try-instantnix [!?] via ❄️  impure (review-shell)
❯ /nix/store/6ld9sdbwf80d4sm20kwc4im68zy4bcmz-singularity-ce-4.1.2/bin/singularity exec /nix/store/q04r56q6bvpdj941qa47db73cigmb8kn-singularity-image-hello-cowsay.img hello
INFO:    Mounting image with FUSE.
WARNING: While checking for rootless overlay support: while looking for mount command: exec: "mount": executable file not found in $PATH
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
FATAL:   While running host post start tasks: while unmounting fuse directory: /run/user/1000/rootfs-3979240412/root: fusermount not available while trying to perform unmount: exec: "fusermount": executable file not found in $PATH
/bin/hello: error while loading shared libraries: libc.so.6: cannot open shared object file: No such file or directory
ERROR:   While running host cleanup tasks: while unmounting fuse directory: /run/user/1000/rootfs-3979240412/root: fusermount not available while trying to perform unmount: exec: "fusermount": executable file not found in $PATH
ERROR:   Unprivileged host cleanup failed: host cleanup failed
FATAL:   host post start process failed: host post start tasks failed
```

With the `singularity` executable from Nixpkgs 23.11 (SingularityCE 4.0.2), the image runs without issue.

Some dependencies seems missing for this version of SingularityCE.
