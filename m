From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksndiamonds: unbreak cross; modernize
Date: Fri, 06 Jun 2025 19:18:31 +0000
Message-ID: <403281.c2950387467@nixpkgs.nixlore.dev>
In-Reply-To: <403281@nixpkgs.nixlore.dev>
References: <403281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403281#issuecomment-2950387467
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the cross build now fails to eval:
```
       … while evaluating 'glibc' to select 'bin' on it
         at /home/pbsds/repos/nixpkgs/prs/pr-403281/pkgs/by-name/sh/shadow/package.nix:103:61:
          102|   preBuild = lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
          103|     substituteInPlace lib/nscd.c --replace /usr/sbin/nscd ${glibc.bin}/bin/nscd
             |                                                             ^
          104|   '';

       error: infinite recursion encountered
       at /home/pbsds/repos/nixpkgs/prs/pr-403281/pkgs/by-name/sh/shadow/package.nix:27:7:
           26|     if stdenv.hostPlatform != stdenv.buildPlatform then
           27|       glibc
             |       ^
           28|     else
```
