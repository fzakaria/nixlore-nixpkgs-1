From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.10.1 -> 2.11.0
Date: Sat, 11 Nov 2023 20:15:55 +0000
Message-ID: <266891.c1806907710@nixpkgs.nixlore.dev>
In-Reply-To: <266891@nixpkgs.nixlore.dev>
References: <266891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266891#issuecomment-1806907710
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to backport a few upstream fixed to get `i686Linux.faad` to compile:

```
faad2> /nix/store/pldw5bd9yc7da0mjh01zd9azbfshpd2c-glibc-2.38-23-dev/include/bits/mathcalls.h:317:1: error: conflicting types for 'lrintf'; have 'long int(float)'
faad2>   317 | __MATHDECL (long int,lrint,, (_Mdouble_ __x));
faad2>       | ^~~~~~~~~~
```
