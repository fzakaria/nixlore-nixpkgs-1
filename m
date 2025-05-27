From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 27 May 2025 10:28:52 +0000
Message-ID: <407434.c2912007136@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2912007136
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having trouble with building [invidious-companion](https://github.com/iv-org/invidious-companion)
>
> ```
> myPackage> Running phase: buildPhase
> myPackage> Executing denoBuildHook
> myPackage> Creating binary
> myPackage> Download https://deno.land/x/crypto@v0.11.0/aes.ts
> myPackage> Download https://deno.land/x/crypto@v0.11.0/block-modes.ts
> myPackage> error: Import 'https://deno.land/x/crypto@v0.11.0/aes.ts' failed.
> myPackage>     0: error sending request for url (https://deno.land/x/crypto@v0.11.0/aes.ts): client error (Connect): dns error: failed to lookup address information: Temporary failure in name resolution: failed to lookup address information: Temporary failure in name resolution
> myPackage>     1: client error (Connect)
> myPackage>     2: dns error: failed to lookup address information: Temporary failure in name resolution
> myPackage>     3: failed to lookup address information: Temporary failure in name resolution
> myPackage>     at file:///build/source/lib/helpers/verifyRequest.ts:2:21
> myPackage> build for myPackage-0.1.0 failed in buildPhase with exit code 1
> ```
>
> For some reason the `deno compile` in the build hook is trying to download deps and doesn't pull from the deps nix provides in the FOD.

I'm gonna look into this next week.

Thanks for the other nits. I'm gonna apply them next week.

As I mentioned in an earlier comment, the `deno compile` build has problems anyways with reproducibility. If I don't find an easy fix, I might just drop it from this PR altogether, since I don't really want to get into patching the deno cli, since their internal apis are considered very unstable afaik. Also I am not familiar with rust yet, so even if it was feasible for me and desired by the deno maintainers, I can't make an upstream PR to deno to fix that, atm.

I also looked into the other alternative to building a binary, namely a lib build.
This would mean copying all the dependencies (DENO_DIR, node_modules, vendor) + `src` to `$out`.
Ideally `src` is then also in the right directory so it could be imported by some other deno project.
And it would mean providing some wrapper script around an entrypoint js file and `deno run`.
The problem I encountered was basically this:

<https://github.com/denoland/deno/issues/27791>

When `deno run` is executed it will try to create sqlite db files in DENO_DIR (, node_modules?,  vendor?). In our case these directories would be in the nix store, so they would be read only. `deno run` still executes, but it will always print errors to console and it will degrade performance, since this is basically breaking deno's caching mechanism.

I thought maybe it's possible to have the wrapper script create a local, writable directory, which has symlinks to the deno store.
I haven't tested yet, if deno allows this, though.
