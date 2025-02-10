From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.loongarch64-linux.stdenv` broken
Date: Mon, 10 Feb 2025 23:16:53 +0000
Message-ID: <380901.c2649471462@nixpkgs.nixlore.dev>
In-Reply-To: <380901@nixpkgs.nixlore.dev>
References: <380901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380901#issuecomment-2649471462
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably a missing dependency against loongarch-multilib.h after https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=3c23183652b5de791ba56fd1d7c14a529dc8ef0d 

Even simpler: https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=227b18f5d7616d6d34ac44836a8679de9b43c857 added a new `loongarch-multilib.h` auto-generated file.

Proposed the fix to build it explicitly as:
- https://github.com/NixOS/nixpkgs/pull/381016
