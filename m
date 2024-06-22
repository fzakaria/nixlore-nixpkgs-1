From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sat, 22 Jun 2024 20:58:34 +0000
Message-ID: <320432.c2184188194@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184188194
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On x86_64-linux I'm getting:
> 
> ```
>        >   = note: /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -lstdc++: No such file or directory

perhaps we should be compiling the pkgsLLVM clang so that it translates the `-lstdc++` to `-lc++` by default. this is the behavior for systems where the default c++ library is `-lc++`. there is somewhat of a discussion about this translation as it relates to darwin: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1627127989

alternatively, adding the flag [-stdlib=libc++](https://libcxx.llvm.org/UsingLibcxx.html#using-libc-when-it-is-not-the-system-default) should also work
