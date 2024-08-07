From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Wed, 07 Aug 2024 20:00:00 +0000
Message-ID: <319420.c2274248658@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#issuecomment-2274248658
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I'd call this common personally

For what it's worth, I ran into a fair few cases of things which expect `/usr/bin/env` to be present during build, which seems fair-enough given that POSIX requires it to be available IIRC.

`patchShebangs` is a workable solution if the scripts are present in the source tree, though it gets tedious when there are many scripts and it's not obvious whether they are run at build- or run-time; worse, errors won't be apparent until someone cross-compiles the drv and tries to use it.

However, it gets downright painful when the scripts are generated during the build, and even more error-prone: one must patch whatever is generating the scripts (or somehow run part of the build, then `patchShebangs` then resume the build) and it's even more difficult to ensure the scripts are only used during the build and not shipped in the output.

All in all, that seems to me like extra tedium for packagers, and a source of subtle cross-compilation bugs.
