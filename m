From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] lima-bin: 0.17.2 -> 0.18.0
Date: Sat, 16 Dec 2023 15:37:01 +0000
Message-ID: <273603.c1858845609@nixpkgs.nixlore.dev>
In-Reply-To: <273603@nixpkgs.nixlore.dev>
References: <273603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273603#issuecomment-1858845609
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Are you referring to the build failure on Hydra: https://github.com/NixOS/nixpkgs/pull/273603/checks?check_run_id=19535403495?

If so, then this is probably a false positive as the runner is an aarch64-runner which tries to run colima on x86_64-darwin using rosetta emulation. However, colima (more precisley limactl) is an edge case where this does not work because limactl can distinguish between running natively and under rosetta and thus fails as expected with `limactl is running under rosetta, please reinstall lima with native arch`.

@NixOS/darwin-maintainers: Can somebody with a `x86_64-darwin` machine build this?
