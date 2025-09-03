From: "radimkrcmar" <radimkrcmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: fix cross compiler builds
Date: Wed, 03 Sep 2025 07:25:24 +0000
Message-ID: <422046.c3248014887@nixpkgs.nixlore.dev>
In-Reply-To: <422046@nixpkgs.nixlore.dev>
References: <422046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422046#issuecomment-3248014887
X-GitHub-Login: radimkrcmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging the gcc team in case PRs are supposed to do it manually: @Synthetica9 @vcunat @Ericson2314 

This PR stops applying a patch that starts with this note:
```
Patch to make the target libraries 'configure' scripts find the proper CPP.
I noticed that building the mingw32 cross compiler.
Looking at the build script for mingw in archlinux, I think that only nixos
needs this patch. I don't know why.
```
which makes me think that it's not needed anymore, since mingw32 cross compiler builds fine without it.

In any case, no gcc15 cross compilers build right now, so this PR strictly improves the situation, and tries to lower the maintenance burden of nix-specific patches.
