From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hspec-discover-2.7.10
Date: Tue, 17 Sep 2024 11:59:54 +0000
Message-ID: <340320.c2355512185@nixpkgs.nixlore.dev>
In-Reply-To: <340320@nixpkgs.nixlore.dev>
References: <340320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340320#issuecomment-2355512185
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like reproducing (what I believe is the same issue) is as simple as:
```
import GHC.Clock
main = getMonotonicTime >>= print
```
I don't know how to run ghcjs jsexes at the CLI, so I have the browser backtrace which seems close enough:
```
uncaught exception in Haskell main thread: ReferenceError: h$getMonotonicNSec is not defined [rts.js:6573:28](file:///home/lukas/Main.jsexe/rts.js)
h$baseZCGHCziClockzigetMonotonicTime1_e@file:///home/lukas/Main.jsexe/out.js:28564:3
h$runThreadSlice@file:///home/lukas/Main.jsexe/rts.js:7499:11
h$runThreadSliceCatch@file:///home/lukas/Main.jsexe/rts.js:7467:12
h$mainLoop@file:///home/lukas/Main.jsexe/rts.js:7462:9
partiallyApplied/<@file:///home/lukas/Main.jsexe/rts.js:2504:25
runIfPresent@file:///home/lukas/Main.jsexe/rts.js:2518:21
onGlobalMessage@file:///home/lukas/Main.jsexe/rts.js:2554:29
```
Smells like a ghcjs problem, though we don't exactly ship the upstream ghcjs 8.10, but a fork of Obsidian Systems. cc @dfordivam @obsidian-systems-maintenance
