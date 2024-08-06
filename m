From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rospo: init at 0.12.1
Date: Tue, 06 Aug 2024 18:56:16 +0000
Message-ID: <332753.r2222028624@nixpkgs.nixlore.dev>
In-Reply-To: <332753@nixpkgs.nixlore.dev>
References: <332753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332753#pullrequestreview-2222028624
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the contribution @sikmir

Tested compilation in my `x86_64-linux` with `nixpkgs-review` and it seems there's some kind of problem in the checkPhase of the rospo project.
```
$ nix build --file /nix/store/908x2xj0h2sv0lzdsp33b6w1iv1v90l4-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/sysdig/.cache/nixpkgs-review/rev-7b437c85c1217852ee173616d56c24c0e93f967c/nixpkgs nixpkgs-overlays=/tmp/tmp29dr7yyu --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/sysdig/.cache/nixpkgs-review/rev-7b437c85c1217852ee173616d56c24c0e93f967c/nixpkgs --argstr nixpkgs-config-path /tmp/tmpcwt5nt46.nix --argstr attrs-path /home/sysdig/.cache/nixpkgs-review/rev-7b437c85c1217852ee173616d56c24c0e93f967c/attrs.nix
error: builder for '/nix/store/a4ka5nn97dv3lsc7qk4203m438w1gij7-rospo-0.12.1.drv' failed with exit code 1;
       last 10 log lines:
       > os.(*Process).wait(0xc000206e00?)
       >        /nix/store/kqf4gwhq1yrchvmvqjh4adc4y9hxp9xk-go-1.22.5/share/go/src/os/exec_unix.go:17 +0x12
       > os.(*Process).Wait(...)
       >   /nix/store/kqf4gwhq1yrchvmvqjh4adc4y9hxp9xk-go-1.22.5/share/go/src/os/exec.go:134
       > github.com/ferama/rospo/pkg/sshd.(*channelHandler).handleShellExecRequest.func1()
       >   /build/source/pkg/sshd/channel_handler.go:132 +0x4a
       > created by github.com/ferama/rospo/pkg/sshd.(*channelHandler).handleShellExecRequest in goroutine 140
       >     /build/source/pkg/sshd/channel_handler.go:131 +0xc45
       > FAIL      github.com/ferama/rospo/pkg/sshc        7.590s
       > FAIL
       For full logs, run 'nix log /nix/store/a4ka5nn97dv3lsc7qk4203m438w1gij7-rospo-0.12.1.drv'.
error: 1 dependencies of derivation '/nix/store/agkhl18crvgwvg6i8qqm6baj54xv2bfj-review-shell.drv' failed to build
1 package failed to build:
rospo
```
See detailed nix log
<pre>`
sourcing setup hook '/nix/store/lixqzq525cw2l89z3nsayp2rmj1c93rg-install-shell-files/nix-support/setup-hook'
sourcing setup hook '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42/nix-support/setup-hook'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/7x8z4a7xdshmi7wgg50sa1d9iqqsnlxj-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/7x8z4a7xdshmi7wgg50sa1d9iqqsnlxj-source
source root is source
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd
Building subPackage ./cmd/cmnflags
Building subPackage ./pkg/conf
Building subPackage ./pkg/logger
Building subPackage ./pkg/registry
Building subPackage ./pkg/rio
Building subPackage ./pkg/rpty
Building subPackage ./pkg/sshc
Building subPackage ./pkg/sshd
Building subPackage ./pkg/tun
Building subPackage ./pkg/utils
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
ok  	github.com/ferama/rospo/pkg/conf	0.002s
ok  	github.com/ferama/rospo/pkg/registry	0.001s
ok  	github.com/ferama/rospo/pkg/rio	0.002s
[SSHC] 2024/08/06 18:46:09 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:09 using identity at ../../testdata/client
[SSHC] 2024/08/06 18:46:09 connecting to 127.0.0.1:48738
[SSHC] 2024/08/06 18:46:09 dial INTO remote server error. dial tcp 127.0.0.1:48738: connect: connection refused
[SSHC] 2024/08/06 18:46:09 error while connecting dial tcp 127.0.0.1:48738: connect: connection refused
[SSHD] 2024/08/06 18:46:11 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:11 authorized_keys: [../../testdata/authorized_keys]
[SSHD] 2024/08/06 18:46:11 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:11 listening on 127.0.0.1:35993
[SSHC] 2024/08/06 18:46:11 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:11 using identity at testdata/client
[SSHC] 2024/08/06 18:46:11 connecting to hop nixbld@127.0.0.1:48739
[SSHC] 2024/08/06 18:46:11 dial INTO remote server error. dial tcp 127.0.0.1:48739: connect: connection refused
[SSHC] 2024/08/06 18:46:11 error while connecting dial tcp 127.0.0.1:48739: connect: connection refused
[SSHD] 2024/08/06 18:46:13 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:13 authorized_keys: [../../testdata/authorized_keys]
[SSHD] 2024/08/06 18:46:13 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:13 listening on 127.0.0.1:35263
[SSHC] 2024/08/06 18:46:14 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:14 using identity at ../../testdata/client
[SSHC] 2024/08/06 18:46:14 connecting to 127.0.0.1:48738
[SSHC] 2024/08/06 18:46:14 dial INTO remote server error. dial tcp 127.0.0.1:48738: connect: connection refused
[SSHC] 2024/08/06 18:46:14 error while connecting dial tcp 127.0.0.1:48738: connect: connection refused
[SSHD] 2024/08/06 18:46:14 connection from 127.0.0.1:58542
[SSHD] 2024/08/06 18:46:14 active sessions: 1
[SSHC] 2024/08/06 18:46:14 using known_hosts file at /build/rospo_known_hosts2338026623
[SSHC] 2024/08/06 18:46:14 WARNING: 127.0.0.1:35263 is not trusted, adding this key:

ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDdTiiWRE2kZYw3030lzdaK5EbNMhPE1uLA1M/nDDyfobhQ4L8G10kdqQ0FQ653Td8GHAXNkfow9N9RLx5rC4Pr0tGJQ/iOXw0ff2pa09gIYQGe/cL76oLSSLVwlNcbyU8JVNvoOCE1mr3se2MKu6fOqSWKB41ehj7UewReZkuLIJT1LQ84yQWo0vP1TFV03U+1bSvUa5mngFEohLRmeGObDGWMFvMaISJP3LA9QWw0bxHuYH2nL2kbfw2uvM6erbdh870De476gPO4/0qpKASPoIq
jJpp8VU7bfVVInPPBdCZGN+pEGb62051hYNadHeXUvV+BnVUcl6gNuHRqYueu0z0Q/jpf/KdZRVOyMpl5kcUUNfvFe9EImOjdibDpX8zO7krMqbC9uHflv2EflYFF7olnmagPvJp7aIOSsgZB3flldR8QJW5BtBPk5zvKcQDOGqQFna/Sxd9XoGlXklW+OgpZl8rcKf2WF08kem+H5/CatxYDXuo9g0awxmLP3EoAv4+x1nVsbenezQti8CFCJYv/2PLxwD5IWm2F+DcRwK4XKZuzleFAqPqyD2ubRaWK/ufWrjWp1j663KZGjuVbkh
WAfcXxJEMm1tE5e4iT4pSoNPv6VoqDvaKNUwLzYY5q0n0wh0cdPVgo8uc+bJkogvZr9FLOYSAgkD1v7kIfWw==

to known_hosts file.
[SSHD] 2024/08/06 18:46:14 client connection error [ssh: no auth passed yet]
[SSHD] 2024/08/06 18:46:14 client session terminated
[SSHD] 2024/08/06 18:46:14 active sessions: 0
[SSHC] 2024/08/06 18:46:14 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:14 using identity at ../../testdata/client
[SSHC] 2024/08/06 18:46:14 connecting to 127.0.0.1:35263
[SSHD] 2024/08/06 18:46:14 connection from 127.0.0.1:58558
[SSHD] 2024/08/06 18:46:14 active sessions: 1
[SSHC] 2024/08/06 18:46:14 using known_hosts file at /build/rospo_known_hosts2338026623

 .---------------.
 | 🐸 rospo sshd |
 .---------------.

[SSHD] 2024/08/06 18:46:14 127.0.0.1:58558 authenticate with ssh-rsa
[SSHD] 2024/08/06 18:46:14 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:14 logged in SHA256:JNnK7lFLj0twcO3fn/RAzD7yfP5sI6sZde9Zm724nfU
[SSHC] 2024/08/06 18:46:14 connected to remote server at 127.0.0.1:35263
[SSHC] 2024/08/06 18:46:14 starting client keep alive
[SSHD] 2024/08/06 18:46:14 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:14 authorized_keys: [../../testdata/authorized_keys]
[SSHD] 2024/08/06 18:46:14 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:14 listening on 127.0.0.1:36335
[SSHD] 2024/08/06 18:46:14 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:14 authorized_keys: [../../testdata/authorized_keys]
[SSHD] 2024/08/06 18:46:14 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:14 listening on 127.0.0.1:35951
[SSHD] 2024/08/06 18:46:15 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:15 authorized_keys: [../../testdata/authorized_keys2]
[SSHD] 2024/08/06 18:46:15 loading keys from file ../../testdata/authorized_keys2
[SSHD] 2024/08/06 18:46:15 listening on 127.0.0.1:32933
[SSHC] 2024/08/06 18:46:15 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:15 using identity at ../../testdata/client
[SSHC] 2024/08/06 18:46:15 connecting to hop nixbld@127.0.0.1:35951
[SSHD] 2024/08/06 18:46:15 connection from 127.0.0.1:37518
[SSHD] 2024/08/06 18:46:15 active sessions: 1
[SSHD] 2024/08/06 18:46:15 127.0.0.1:37518 authenticate with ssh-rsa
[SSHD] 2024/08/06 18:46:15 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:15 logged in SHA256:JNnK7lFLj0twcO3fn/RAzD7yfP5sI6sZde9Zm724nfU
[SSHC] 2024/08/06 18:46:15 reached the jump host nixbld@127.0.0.1:35951
[SSHC] 2024/08/06 18:46:15 connecting to hop nixbld@127.0.0.1:32933
[SSHD] 2024/08/06 18:46:15 connection from 127.0.0.1:45166
[SSHD] 2024/08/06 18:46:15 active sessions: 1
[SSHD] 2024/08/06 18:46:15 127.0.0.1:45166 authenticate with ssh-rsa
[SSHD] 2024/08/06 18:46:15 loading keys from file ../../testdata/authorized_keys2
[SSHD] 2024/08/06 18:46:15 logged in SHA256:91EqI1VJhBqORauh8Rd13+UdsTCK20iiMSEK49oKf3s
[SSHC] 2024/08/06 18:46:15 reached the jump host nixbld@127.0.0.1:32933
[SSHC] 2024/08/06 18:46:15 connecting to nixbld@127.0.0.1:36335
[SSHD] 2024/08/06 18:46:15 connection from 127.0.0.1:41584
[SSHD] 2024/08/06 18:46:15 active sessions: 1

 .---------------.
 | 🐸 rospo sshd |
 .---------------.

[SSHD] 2024/08/06 18:46:15 127.0.0.1:41584 authenticate with ssh-rsa
[SSHD] 2024/08/06 18:46:15 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:15 logged in SHA256:JNnK7lFLj0twcO3fn/RAzD7yfP5sI6sZde9Zm724nfU
[SSHC] 2024/08/06 18:46:15 starting client keep alive
[SSHD] 2024/08/06 18:46:15 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:15 authorized_keys: []
[SSHC] 2024/08/06 18:46:15 error while sending keep alive EOF
[SSHD] 2024/08/06 18:46:15 client session terminated
[SSHD] 2024/08/06 18:46:15 active sessions: 0
[SSHD] 2024/08/06 18:46:15 listening on 127.0.0.1:37007
[SSHC] 2024/08/06 18:46:16 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:16 using identity at /build/.ssh/id_rsa
[SSHC] 2024/08/06 18:46:16 connecting to 127.0.0.1:37007
[SSHD] 2024/08/06 18:46:16 connection from 127.0.0.1:49198
[SSHD] 2024/08/06 18:46:16 active sessions: 1

 .---------------.
 | 🐸 rospo sshd |
 .---------------.

[SSHD] 2024/08/06 18:46:16 logged in
[SSHC] 2024/08/06 18:46:16 connected to remote server at 127.0.0.1:37007
[SSHC] 2024/08/06 18:46:16 starting client keep alive
[SSHC] 2024/08/06 18:46:16 error while sending keep alive EOF
[SSHD] 2024/08/06 18:46:16 loading server key at: '../../testdata/server'
[SSHD] 2024/08/06 18:46:16 client session terminated
[SSHD] 2024/08/06 18:46:16 active sessions: 0
[SSHD] 2024/08/06 18:46:16 authorized_keys: [../../testdata/authorized_keys]
[SSHD] 2024/08/06 18:46:16 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:16 listening on 127.0.0.1:39711
[SSHC] 2024/08/06 18:46:16 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:16 using identity at testdata/client
[SSHC] 2024/08/06 18:46:16 connecting to hop nixbld@127.0.0.1:48739
[SSHC] 2024/08/06 18:46:16 dial INTO remote server error. dial tcp 127.0.0.1:48739: connect: connection refused
[SSHC] 2024/08/06 18:46:16 error while connecting dial tcp 127.0.0.1:48739: connect: connection refused
[SSHC] 2024/08/06 18:46:16 trying to connect to remote server...
[SSHC] 2024/08/06 18:46:16 using identity at ../../testdata/client
[SSHC] 2024/08/06 18:46:16 connecting to 127.0.0.1:39711
[SSHD] 2024/08/06 18:46:16 connection from 127.0.0.1:43740
[SSHD] 2024/08/06 18:46:16 active sessions: 1

 .---------------.
 | 🐸 rospo sshd |
 .---------------.

[SSHD] 2024/08/06 18:46:16 127.0.0.1:43740 authenticate with ssh-rsa
[SSHD] 2024/08/06 18:46:16 loading keys from file ../../testdata/authorized_keys
[SSHD] 2024/08/06 18:46:16 logged in SHA256:JNnK7lFLj0twcO3fn/RAzD7yfP5sI6sZde9Zm724nfU
[SSHC] 2024/08/06 18:46:16 connected to remote server at 127.0.0.1:39711
[SSHC] 2024/08/06 18:46:16 starting client keep alive
[SSHD] 2024/08/06 18:46:16 fork/exec /noshell: no such file or directory
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0x4add32]

goroutine 118 [running]:
os.(*Process).wait(0xc000206e00?)
	/nix/store/kqf4gwhq1yrchvmvqjh4adc4y9hxp9xk-go-1.22.5/share/go/src/os/exec_unix.go:17 +0x12
os.(*Process).Wait(...)
	/nix/store/kqf4gwhq1yrchvmvqjh4adc4y9hxp9xk-go-1.22.5/share/go/src/os/exec.go:134
github.com/ferama/rospo/pkg/sshd.(*channelHandler).handleShellExecRequest.func1()
	/build/source/pkg/sshd/channel_handler.go:132 +0x4a
created by github.com/ferama/rospo/pkg/sshd.(*channelHandler).handleShellExecRequest in goroutine 140
	/build/source/pkg/sshd/channel_handler.go:131 +0xc45
FAIL	github.com/ferama/rospo/pkg/sshc	7.590s
FAIL
`</pre>
