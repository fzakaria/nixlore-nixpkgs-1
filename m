From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 18 Feb 2024 21:24:49 +0000
Message-ID: <289593.c1951449398@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-1951449398
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig, but… those directories are **empty** (as commented and checked by the test, and I'll make it even more obvious by using `rmdir`) and [they are forced on us by systemd](https://discourse.nixos.org/t/hardening-systemd-services/17147/18), so much so that in the tests, because each `chroot-exec` starts a socket activated service they are (re)created by each `chroot-exec`.
The only reason why those directories were not present before is because `TemporaryFileSystem=` somehow prevents them from being created by systemd, which only raises ["an ugly error and not a hard failure"](https://github.com/NixOS/nixpkgs/pull/57519#issue-419986659).
So I don't understand your concern here.
It should be possible to `rmdir` those empty directories with an `ExecStartPre=+`, but I don't see what additional security this would bring. To the contrary, doing so would then let a `BindPaths=` to a subpath creates them as an ancestor directory, which uses `UMask=`, which might raise a security concern by setting too relaxed permissions.
