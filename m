From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 08:48:48 +0000
Message-ID: <343185.c2376340370@nixpkgs.nixlore.dev>
In-Reply-To: <343185@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#issuecomment-2376340370
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failed on x86_64-darwin:
> 
> ```
> In file included from core/src/tbox/tbox/src/tbox/platform/file.c:41:
> core/src/tbox/tbox/src/tbox/platform/posix/file.c:697:34: error: use of undeclared identifier 'UTIME_OMIT'
>             else ts[0].tv_nsec = UTIME_OMIT;
>                                  ^
> core/src/tbox/tbox/src/tbox/platform/posix/file.c:699:34: error: use of undeclared identifier 'UTIME_OMIT'
>             else ts[1].tv_nsec = UTIME_OMIT;
>                                  ^
> core/src/tbox/tbox/src/tbox/platform/posix/file.c:700:19: error: call to undeclared function 'utimensat'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
>             ok = !utimensat(AT_FDCWD, path, ts, 0);
>                   ^
> core/src/tbox/tbox/src/tbox/platform/posix/file.c:715:38: error: use of undeclared identifier 'UTIME_OMIT'
>                 else ts[0].tv_nsec = UTIME_OMIT;
>                                      ^
> core/src/tbox/tbox/src/tbox/platform/posix/file.c:717:38: error: use of undeclared identifier 'UTIME_OMIT'
>                 else ts[1].tv_nsec = UTIME_OMIT;
>                                      ^
> core/src/tbox/tbox/src/tbox/platform/posix/file.c:718:23: error: call to undeclared function 'futimens'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
>                 ok = !futimens(tb_file2fd(file), ts);
>                       ^
> 6 errors generated.
> ```
> 
> [logs.ofborg.org?key=nixos/nixpkgs.343185&attempt_id=e2479983-f76a-4d28-a737-c1bc19a2ce6b](https://logs.ofborg.org/?key=nixos/nixpkgs.343185&attempt_id=e2479983-f76a-4d28-a737-c1bc19a2ce6b)

Surprising 🙁 I'll test it later.
