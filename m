From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: 0.14.171 -> 0.14.175
Date: Fri, 19 Jan 2024 12:53:58 +0000
Message-ID: <278460.c1900363234@nixpkgs.nixlore.dev>
In-Reply-To: <278460@nixpkgs.nixlore.dev>
References: <278460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278460#issuecomment-1900363234
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e thanks for the review! I don't have access to a mac system, which makes that build failure much harder to debug. Looking around at the zig source code for that error, I think I'm almost sure it's coming from https://github.com/ziglang/zig/blob/b80cad24840700ead20b59734916bf3d4d4ba87c/lib/std/zig/system/darwin.zig#L15-L19
which (if I understand correctly) will never succeed in Nix builds. Either we'll need more zig patches in nixpkgs, or zig has to fix that on their code.

For now, I removed the darwin support flag for this package, because it seems to be something I can't fix right now, and/or that would require me to go on a loop with ofborg until I find the magical words to get it to build (and I'm unwilling to go through this pain).

I'm apprehensive to open an issue with zig though, because I just don't have a mac system to provide any meaningful support in debugging and/or verifying any fix.

As for the weekly releases - they don't have any "stable" releases so far, but they're aiming to have their first stable release this year and are tracking the remaining work in https://github.com/tigerbeetle/tigerbeetle/issues/259. I'm building all the support in nixpkgs/nixos that I need for tigerbeetle already because I'm already using it in my own preproduction stack, and will continue to use it after it has its first stable release.
