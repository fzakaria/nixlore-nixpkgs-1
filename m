From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Fri, 23 May 2025 16:53:24 +0000
Message-ID: <407434.c2905113550@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2905113550
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having trouble with building [invidious-companion](https://github.com/iv-org/invidious-companion)
```
myPackage> Running phase: buildPhase
myPackage> Executing denoBuildHook
myPackage> Creating binary
myPackage> Download https://deno.land/x/crypto@v0.11.0/aes.ts
myPackage> Download https://deno.land/x/crypto@v0.11.0/block-modes.ts
myPackage> error: Import 'https://deno.land/x/crypto@v0.11.0/aes.ts' failed.
myPackage>     0: error sending request for url (https://deno.land/x/crypto@v0.11.0/aes.ts): client error (Connect): dns error: failed to lookup address information: Temporary failure in name resolution: failed to lookup address information: Temporary failure in name resolution
myPackage>     1: client error (Connect)
myPackage>     2: dns error: failed to lookup address information: Temporary failure in name resolution
myPackage>     3: failed to lookup address information: Temporary failure in name resolution
myPackage>     at file:///build/source/lib/helpers/verifyRequest.ts:2:21
myPackage> build for myPackage-0.1.0 failed in buildPhase with exit code 1
```
For some reason the `deno compile` in the build hook is trying to download deps and doesn't pull from the deps nix provides in the FOD.
