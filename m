From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace direct PR references to commits in patches
Date: Sat, 04 Jan 2025 10:54:46 +0000
Message-ID: <370724.c2571252717@nixpkgs.nixlore.dev>
In-Reply-To: <370724@nixpkgs.nixlore.dev>
References: <370724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370724#issuecomment-2571252717
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up on creating `full_index` treewide, here is my take on this if someone wants to try:

```
rg -HIl fetchpatch2 | xargs -I{} perl -0777 -i -pe 's/(fetchpatch2(?:.*\n.*)+url ?= ?".*github[^"]*)(")/$1?full_index=1$2/g' {}
```

False positives are:
- It doesn't detect if `full_index` is already present
- It works on `fetchurl`

I gave up after seeing those two
