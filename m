From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: make-ext4-fs
Date: Fri, 04 Oct 2024 22:49:47 +0000
Message-ID: <337884.c2394763207@nixpkgs.nixlore.dev>
In-Reply-To: <337884@nixpkgs.nixlore.dev>
References: <337884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337884#issuecomment-2394763207
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I hit the same error when building an armv7l image with QEMU binfmt wrapper today. Pulling this commit into my 24.05 build didn't resolve it for me though. `mkfs.ext4` still guessed 6000 inodes less then the `buildCommand` computed by `find |wc -l`. 

`mkfs.ext4 -N $numInodes` worked for me.

Bye
