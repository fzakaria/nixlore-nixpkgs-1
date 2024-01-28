From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf is potentially being miscompiled
Date: Sun, 28 Jan 2024 18:26:08 +0000
Message-ID: <282983.c1913682693@nixpkgs.nixlore.dev>
In-Reply-To: <282983@nixpkgs.nixlore.dev>
References: <282983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282983#issuecomment-1913682693
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's a valid `override`/`overrideAttrs` to get it to build a version that works?
I tried:
```nix
let gcc12_stdenv = pkgs.overrideCC pkgs.stdenv pkgs.gcc12;
in linuxKernel.packages.linux_6_7.perf.override { stdenv = gcc12_stdenv; }
```
but the resulting derivation still segfaults in the exact same way 😥
