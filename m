From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: restrict zinstall to aarch and risc-v
Date: Mon, 12 May 2025 20:08:11 +0000
Message-ID: <403067.c2873847525@nixpkgs.nixlore.dev>
In-Reply-To: <403067@nixpkgs.nixlore.dev>
References: <403067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403067#issuecomment-2873847525
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in our case, we'd like to build the Linux kernel on `loongarch64-linux` with `linux-kernel.target = "vmlinuz.efi"`.

- Currently, `installTargets` is inferred to be `[ "zinstall" ]`, an invalid value on LoongArch, so that the build fails in the install phase. If you look at #402689 which defines `linux-kernel`, the current workaround is to set `installTarget = "install"`, which is not optimal (considering that no platform in `lib.systems` set `linux-kernel.installTarget` explicitly).
- If we fix the logic as in this PR, `installTargets` becomes `[ "install" ]`, which is the expected value. We can therefore drop the line explicitly setting `installTarget` there.

I hope this answers your question.
