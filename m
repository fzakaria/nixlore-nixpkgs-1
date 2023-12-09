From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: patch shebang in fzf-tmux
Date: Sat, 09 Dec 2023 12:36:28 +0000
Message-ID: <272497.r1773690466@nixpkgs.nixlore.dev>
In-Reply-To: <272497@nixpkgs.nixlore.dev>
References: <272497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272497#pullrequestreview-1773690466
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change is indeed wrong because it replaces `/usr/bin/env bash` with a shell from the build platform rather than the host platform. If you e.g. build on an x86_64-linux machine `pkgsCross.aarch64-multiplatform.fzf`, you can still execute `$out/bin/fzf-tmux` because the x86_64-linux bash is used.

As you can see in
https://github.com/NixOS/nixpkgs/blob/cb57a83355ee93eb23c0c83981108434aff67421/pkgs/build-support/setup-hooks/patch-shebangs.sh#L80
for files in `/nix/store` the `HOST_PATH` is used rather than the `PATH` to replace executables with absolute paths and `$HOST_PATH` only contains the buildInputs, i.e. `ncurses`, but no bash.
Because of that, `newPath` in
https://github.com/NixOS/nixpkgs/blob/cb57a83355ee93eb23c0c83981108434aff67421/pkgs/build-support/setup-hooks/patch-shebangs.sh#L109
is empty and thus nothing will be patched.

The correct fix should be adding `bash` to `buildInputs`.
Also, when looking at `fzf-tmux` there needs far more stuff to be patched to be truly self-contained, at least

* coreutils for `dirname`, `cat`, `mkfifo` and probably more
* tmux
* perhaps also `fzf` to not rely on it being in `$PATH` for this to work
