From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Tue, 03 Jun 2025 11:37:19 +0000
Message-ID: <399014.c2934828984@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2934828984
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that while `fomit-frame-pointer` should be present for all targets `momit-leaf-frame-pointer` us not:

```
$ git grep omit-leaf-frame-pointer | fgrep .opt
gcc/config/aarch64/aarch64.opt:momit-leaf-frame-pointer
gcc/config/bfin/bfin.opt:momit-leaf-frame-pointer
gcc/config/i386/i386.opt:momit-leaf-frame-pointer
gcc/config/riscv/riscv.opt:momit-leaf-frame-pointer

$ git grep omit-frame-pointer | fgrep .opt
gcc/common.opt:fomit-frame-pointer
```
