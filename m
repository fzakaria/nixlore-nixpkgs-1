From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: stop running strip-preserve-atime.test
Date: Fri, 01 Mar 2024 07:45:18 +0000
Message-ID: <292379.c1972682869@nixpkgs.nixlore.dev>
In-Reply-To: <292379@nixpkgs.nixlore.dev>
References: <292379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292379#issuecomment-1972682869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc lib.teams.llvm: @dtzWill @Ericson2314 @lovek323 @alyssais @RaitoBezarius @rrbutani @sternenseemann

checked build on x64 linux -- passed, unsurprisingly. was planning to merge once get verification that the darwin builds passed but should ping maintainers givin that evail failed due to tzdata bug https://github.com/NixOS/nixpkgs/pull/292480. no modifications related to eval so seems ok to skip here.
```console
GC_INITIAL_HEAP_SIZE=4g nix-env -f =(curl -s https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix) -qaP --no-name --out-path --argstr path $PWD --arg checkMeta true > out-paths
```
succeeds locally
