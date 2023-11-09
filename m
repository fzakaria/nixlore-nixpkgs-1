From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 10.3.3 -> 10.4
Date: Thu, 09 Nov 2023 20:22:29 +0000
Message-ID: <261924.c1804619783@nixpkgs.nixlore.dev>
In-Reply-To: <261924@nixpkgs.nixlore.dev>
References: <261924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261924#issuecomment-1804619783
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that sucks. Looks like `fetchpatch` doesn't work on patches that just change the modes of files?
```
error: Normalized patch '/private/tmp/nix-build-0002-remove-executable-bit.patch.drv-0/patch' is empty (while the fetched file was not)!
Did you maybe fetch a HTML representation of a patch instead of a raw patch?
Fetched file was:
From e2a945624b74e5d42dc85e9c1f992315dd154db1 Mon Sep 17 00:00:00 2001
From: roblabla <unfiltered@roblab.la>
Date: Thu, 9 Nov 2023 21:09:19 +0100
Subject: [PATCH] Remove executable bit on various non-executable files

---
 Ghidra/Processors/MIPS/data/languages/mips.sinc     |   0
 .../GhidraClass/Advanced/Examples/animals.cpp       |   0
 GhidraDocs/GhidraClass/Advanced/GHIDRA_1.png        | Bin
 .../improvingDisassemblyAndDecompilation.tex        |   0
 4 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 Ghidra/Processors/MIPS/data/languages/mips.sinc
 mode change 100755 => 100644 GhidraDocs/GhidraClass/Advanced/Examples/animals.cpp
 mode change 100755 => 100644 GhidraDocs/GhidraClass/Advanced/GHIDRA_1.png
 mode change 100755 => 100644 GhidraDocs/GhidraClass/Advanced/improvingDisassemblyAndDecompilation.tex

diff --git a/Ghidra/Processors/MIPS/data/languages/mips.sinc b/Ghidra/Processors/MIPS/data/languages/mips.sinc
old mode 100755
new mode 100644
diff --git a/GhidraDocs/GhidraClass/Advanced/Examples/animals.cpp b/GhidraDocs/GhidraClass/Advanced/Examples/animals.cpp
old mode 100755
new mode 100644
diff --git a/GhidraDocs/GhidraClass/Advanced/GHIDRA_1.png b/GhidraDocs/GhidraClass/Advanced/GHIDRA_1.png
old mode 100755
new mode 100644
diff --git a/GhidraDocs/GhidraClass/Advanced/improvingDisassemblyAndDecompilation.tex b/GhidraDocs/GhidraClass/Advanced/improvingDisassemblyAndDecompilation.tex
old mode 100755
new mode 100644
```
