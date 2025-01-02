From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Thu, 02 Jan 2025 12:49:13 +0000
Message-ID: <370176.c2567726921@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#issuecomment-2567726921
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `-D_LIBCPP___FWD_COMPLEX_H` is required to build.
> 
> I don't really mind having the third line, but just to be sure I know how to test Clang fixes: I replaced `stdenv` by `clangStdenv` in the derivation and it built with just "-D_GLIBCXX_COMPLEX -D_LIBCPP_COMPLEX" on Linux. Should I be testing differently?

that just pulls in `libstd++` you need `libc++` which is `libcxxStdenv`
