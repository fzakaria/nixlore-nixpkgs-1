From: "tomgray" <tomgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] zfs: 2.2.5 -> 2.2.6
Date: Fri, 13 Sep 2024 13:23:10 +0000
Message-ID: <340382.c2348955082@nixpkgs.nixlore.dev>
In-Reply-To: <340382@nixpkgs.nixlore.dev>
References: <340382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340382#issuecomment-2348955082
X-GitHub-Login: tomgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `release-24.05` from commit `c5672ec7cbac38685781356e7c24595028c810b2` and I received a libre kernel. This is unexpected? Presumably most users would want a non-libre kernel so that they can load binary firmwares for wifi cards, processor, etc.

Repro:
```
-bash-3.2$ git checkout c5672ec7cbac38685781356e7c24595028c810b2
Note: switching to 'c5672ec7cbac38685781356e7c24595028c810b2'.

<snip>

HEAD is now at c5672ec7cbac [Backport release-24.05] double-conversion: Allow static linking (#341273)
-bash-3.2$ nix repl
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :lf .
Added 17 variables.

nix-repl> legacyPackages.x86_64-linux.zfs.latestCompatibleLinuxPackages.kernel.version
"6.10.9"

nix-repl> legacyPackages.x86_64-linux.zfs.latestCompatibleLinuxPackages.kernel.isLibre
true
```
