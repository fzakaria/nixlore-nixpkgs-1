From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.{clang,tblgen}: fix builds on aarch64
Date: Thu, 13 Feb 2025 15:03:58 +0000
Message-ID: <381163.c2656882755@nixpkgs.nixlore.dev>
In-Reply-To: <381163@nixpkgs.nixlore.dev>
References: <381163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381163#issuecomment-2656882755
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are not many packages which require llvm-17 on aarch64 linux 

It's possible that the `nixpkgs-review` command tried to rebuild everything that depends on llvm then (without -17).

> and rather use some patch in an unmerged PR which seems non-trivial to verify if it has any unintended side-effects just marking llvm-17 broken on aarch64-linux seems like a better option to me.

Makes sense. I lack experience to judge potential side-effects. I needed this change because I tried to use [swift 6.0](https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2510550142) but faced other issues with it further down the road and resigned in favor of docker. Thought I'll just submit a patch as I had it working
