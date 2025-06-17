From: "ostylk" <ostylk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc for powerpc64 ELFv2 ABI
Date: Tue, 17 Jun 2025 22:54:01 +0000
Message-ID: <416907.c2982053557@nixpkgs.nixlore.dev>
In-Reply-To: <416907@nixpkgs.nixlore.dev>
References: <416907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416907#issuecomment-2982053557
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well rust does have support for an ELFv2 linux target, it is ``powerpc64-unknown-linux-musl``. However then you are using musl as libc.

When you want glibc as libc you can only use ELFv1 (so maybe don't use the gnuabielfv2 target)

However, you can create a custom target file for rust (by copying the definitions from powerpc64-unknown-linux-gnu) and setting ``"llvm_abiname": "elfv2"`` to change it to output elfv2 binaries.

Do any of those suggestions solve your issue?
