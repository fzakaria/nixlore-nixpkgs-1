From: "aelbarkani" <aelbarkani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 19:33:41 +0000
Message-ID: <359873.c2508464263@nixpkgs.nixlore.dev>
In-Reply-To: <359873@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#issuecomment-2508464263
X-GitHub-Login: aelbarkani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw @rski tried the commands you proposed in this PR and it seems to be working in my environment (OpenShift containers with SELinux enabled and high constraints on security wtih Ceph volumes mounted, CephFS in this case):
```
# 1000990000 @ workspaceaf516e039e6f4aff-665db5bb48-rjcwg in /projects/project on git:init x [19:29:01] 
$ cp -pr --reflink=auto -- pyproject.toml pyproject.toml.test
cp: Operation not supported (os error 95)

# 1000990000 @ workspaceaf516e039e6f4aff-665db5bb48-rjcwg in /projects/project on git:init x [19:29:26] C:1
$ cp -pr --reflink=auto pyproject.toml pyproject.toml.test 
cp: Operation not supported (os error 95)

# 1000990000 @ workspaceaf516e039e6f4aff-665db5bb48-rjcwg in /projects/project on git:init x [19:30:06] C:1
$ cp -pr --reflink=auto -- pyproject.toml pyproject.toml.test
cp: Operation not supported (os error 95)

# 1000990000 @ workspaceaf516e039e6f4aff-665db5bb48-rjcwg in /projects/project on git:init x [19:30:12] C:1
$ cp -pr -- pyproject.toml pyproject.toml.test 
cp: Operation not supported (os error 95)

# 1000990000 @ workspaceaf516e039e6f4aff-665db5bb48-rjcwg in /projects/project on git:init x [19:30:17] C:1
$ cp -p -- pyproject.toml pyproject.toml.test 
cp: Operation not supported (os error 95)

# 1000990000 @ workspaceaf516e039e6f4aff-665db5bb48-rjcwg in /projects/project on git:init x [19:30:21] C:1
$ cp -r --preserve=mode,timestamps --reflink=auto -- pyproject.toml pyproject.toml.test
```
I'm going to try to reproduce in a Nix flake.
