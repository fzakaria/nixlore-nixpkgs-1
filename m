From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Fri, 02 Aug 2024 19:20:44 +0000
Message-ID: <297144.c2266006295@nixpkgs.nixlore.dev>
In-Reply-To: <297144@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#issuecomment-2266006295
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially broke the PR #329995 since valgrind does a static binary and sanitizers rely on getauxval which isn't in `libc_nonshared.a`.
