From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: remove openvdb override
Date: Wed, 06 Nov 2024 17:27:02 +0000
Message-ID: <354038.c2460372811@nixpkgs.nixlore.dev>
In-Reply-To: <354038@nixpkgs.nixlore.dev>
References: <354038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354038#issuecomment-2460372811
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354038`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- bambu-studio
- bambu-studio.debug
- orca-slicer
- orca-slicer.debug

---

Looks like it got oom-kill-ed again

`g++: fatal error: Killed signal terminated program cc1plus`

`Memory cgroup out of memory: Killed process 308493 (cc1plus)
```
[ 7589.635004] memory: usage 51684088kB, limit 50331648kB, failcnt 1714934
[ 7589.635005] swap: usage 4751940kB, limit 9007199254740988kB, failcnt 0
# ...
[ 7589.635359] Memory cgroup out of memory: Killed process 308387 (cc1plus) total-vm:2397524kB, anon-rss:1467308kB, file-rss:21328kB, shmem-rss:551648kB, UID:30001 pgtables:4444kB oom_score_adj:0
```
