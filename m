From: "luxus" <luxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: remove obsolete patch for boehmgc
Date: Mon, 13 May 2024 16:25:04 +0000
Message-ID: <306036.c2108145138@nixpkgs.nixlore.dev>
In-Reply-To: <306036@nixpkgs.nixlore.dev>
References: <306036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306036#issuecomment-2108145138
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it possible that it got broken on aarch64-darwin? its a dependency of devenv
```
nix log /nix/store/fkdaync4ahz8zc0gs49n3lqzh2kxipr0-boehm-gc-8.2.6.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/fkdaync4ahz8zc0gs49n3lqzh2kxipr0-boehm-gc-8.2.6.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/1knirm8jgazkcgnrv72bajb3vlg039wd-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/bj54wqjwik55hpiq7kgdi4j6wcw07hza-boehmgc-traceable_allocator-public.diff
patching file include/gc_allocator.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file include/gc_allocator.h.rej
```
