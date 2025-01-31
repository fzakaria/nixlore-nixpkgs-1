From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.nodejs
Date: Fri, 31 Jan 2025 09:43:37 +0000
Message-ID: <376886.c2626775118@nixpkgs.nixlore.dev>
In-Reply-To: <376886@nixpkgs.nixlore.dev>
References: <376886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376886#issuecomment-2626775118
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that `-latomic` is glibc (or gcc runtimes?) specific.

* https://github.com/nodejs/node/issues/30093
* https://github.com/nodejs/node/issues/39546

It boils down to [this comment](https://github.com/nodejs/node/issues/39546#issuecomment-1793408229):
> Neither riscv or musl are officially supported targets (i.e. they're self-serve) so you're welcome to send a pull request as long as it doesn't cause regressions on targets that are supported.

For nixpkgs it needs to drop latomic from the build system; or someone needs to upstream a fix into nodejs.
