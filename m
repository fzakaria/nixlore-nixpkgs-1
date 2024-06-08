From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.12.0 -> 0.12.1
Date: Sat, 08 Jun 2024 00:55:35 +0000
Message-ID: <317896.c2155733471@nixpkgs.nixlore.dev>
In-Reply-To: <317896@nixpkgs.nixlore.dev>
References: <317896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317896#issuecomment-2155733471
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur i think there is a misunderstanding -- i am not a committer nor a reviewer but was just pointing out the likely cause of the build failure in ofborg.

FWIW you can test clang with linux doing something like.
```
nix-build --expr 'with import ./. {}; (zig_0_12.override { stdenv = clangStdenv; })'
```
