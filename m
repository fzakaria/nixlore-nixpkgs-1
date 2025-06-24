From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trivalent Browser (previously known as hardened-chromium)
Date: Tue, 24 Jun 2025 22:07:57 +0000
Message-ID: <352131.c3002022252@nixpkgs.nixlore.dev>
In-Reply-To: <352131@nixpkgs.nixlore.dev>
References: <352131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352131#issuecomment-3002022252
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote that comment before looking at Secureblue itself, I eventually did read the docs but forgor about this comment, lmao
I remembered reading few articles/discussions suggesting to use suid sandbox and have user namespaces disabled, wasn't aware of solving this with Selinux. but selinux isn't available yet in nixpkgs, there's an open PR though (https://github.com/NixOS/nixpkgs/pull/396177)

Regarding LD_PRELOAD, Vanadium suggests that it's using malloc from OS

> GrapheneOS already provides a hardened malloc implementation so there's no need for Vanadium to replace it.

(but [here](https://grapheneos.social/@GrapheneOS/111693423025940806) they say that it's using PartitionAlloc)

> In Vanadium, we enable Chromium's PartitionAlloc MTE implementation. 

also Secureblue mentions this in features

> Install and enable [hardened_malloc](https://github.com/GrapheneOS/hardened_malloc) globally, including for Flatpaks.

so in the end I assumed this would be true for Trivalent too :p
