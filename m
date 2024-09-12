From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_topiary:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 12 Sep 2024 11:56:01 +0000
Message-ID: <340964.rc1756713459@nixpkgs.nixlore.dev>
In-Reply-To: <340964.patch.ac573bcf2e12@nixpkgs.nixlore.dev>
References: <340964@nixpkgs.nixlore.dev> <340964.patch.ac573bcf2e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340964#discussion_r1756713459
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/topiary/tree-sitter-bash-update.patch b/pkgs/development/tools/misc/topiary/tree-sitter-bash-update.patch
> @@ -0,0 +1,23 @@
> [...]
> +--- a/Cargo.lock	2024-09-10 11:56:50.347199224 +0700
> ++++ b/Cargo.lock	2024-09-10 11:54:37.112528333 +0700
> +@@ -1383,7 +1383,7 @@
> + [[package]]
> + name = "tree-sitter-bash"
> + version = "0.19.0"
> +-source = "git+https://github.com/tree-sitter/tree-sitter-bash?rev=1b0321ee85701d5036c334a6f04761cdc672e64c#1b0321ee85701d5036c334a6f04761cdc672e64c"
> ++source = "git+https://codeberg.org/toastal/tree-sitter-bash?rev=7d944f110a29be19c727fdb08d0d2784e277a8de#7d944f110a29be19c727fdb08d0d2784e277a8de"

@toastal I couldn't reproduce the issue with fetching from Savahna:
```
❯ git clone https://github.com/tree-sitter/tree-sitter-bash
Cloning into 'tree-sitter-bash'...
remote: Enumerating objects: 2580, done.
remote: Counting objects: 100% (1154/1154), done.
remote: Compressing objects: 100% (329/329), done.
remote: Total 2580 (delta 856), reused 988 (delta 778), pack-reused 1426 (from 1)
Receiving objects: 100% (2580/2580), 16.34 MiB | 16.78 MiB/s, done.
Resolving deltas: 100% (1651/1651), done.

❯ cd tree-sitter-bash
❯ git checkout 1b0321ee85701d5036c334a6f04761cdc672e64c
HEAD is now at 1b0321e Merge pull request #182 from amaanq/fix-conflicts

❯ git submodule init
Submodule 'examples/bash' (https://git.savannah.gnu.org/git/bash.git) registered for path 'examples/bash'
Submodule 'examples/bash-it' (https://github.com/Bash-it/bash-it.git) registered for path 'examples/bash-it'

❯ git submodule update
Cloning into '/tmp/tmp.knu8J5GK0a/tree-sitter-bash/examples/bash'...
Cloning into '/tmp/tmp.knu8J5GK0a/tree-sitter-bash/examples/bash-it'...
Submodule path 'examples/bash': checked out 'a99d905216cc0aac5de0c3050f4afc54e21c6bc5'
Submodule path 'examples/bash-it': checked out 'c3d9c46ef832f808c929a22b36c8ef6dd45cb98a'

❯ ll examples/bash*
examples/bash:
.rw-r--r--  94k nicoo 12 sept. 11:28 ABOUT-NLS
.rw-r--r--  57k nicoo 12 sept. 11:28 aclocal.m4
.rw-r--r--  15k nicoo 12 sept. 11:28 alias.c
.rw-r--r-- 2,3k nicoo 12 sept. 11:28 alias.h
[...]

examples/bash-it:
drwxr-xr-x    - nicoo 12 sept. 11:28 aliases
.rwxr-xr-x 3,0k nicoo 12 sept. 11:28 bash_it.sh
drwxr-xr-x    - nicoo 12 sept. 11:28 completion
[...]
```

`git submodule update` took 3m 21s, which should be no problem during builds, especially once Hydra caches it.
