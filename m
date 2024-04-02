From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Tue, 02 Apr 2024 03:29:01 +0000
Message-ID: <299623.c2031007182@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2031007182
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the segfault error when running `perl -V`
```
$ set c (nix-build -A pkgsStatic.perl); and $c/bin/perl -V
fish: Job 1, 'result/bin/perl -V' terminated by signal SIGSEGV (Address boundary error)
```
dmesg output:
```
[285797.506144] perl[403625]: segfault at 5878ed7 ip 00000000004a5072 sp 00007ffd945de7c0 error 4 in perl[401000+2d3000] likely on CPU 11 (core 6, socket 0)
[285797.506158] Code: 0f b6 4a 01 49 8d 04 82 4c 39 d0 48 0f 45 f0 48 89 74 24 28 48 8b 44 24 10 c7 44 24 08 f6 ff ff ff 4c 8b 48 10 4d 39 cb 73 08 <41> 0f b6 03 89 44 24 08 81 f9 99 00 00 00 0f 87 fa 6c 00 00 48 8d
```
Would like to check this one out a bit before merging
