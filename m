From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Thu, 11 Jan 2024 15:51:17 +0000
Message-ID: <276050.c1887459379@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1887459379
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried building `flutter` from `nixpkgs-unstable` on my x86_64-darwin VM(without the binary cache, `--option substitute false`). And I got a compile error for flutter tools version 3.13.8.
> 
> The binary cache somehow has a successful build of flutter_tools on unstable. But when compiling it locally it doesn't work.. Or at least that's from my experience on a VM.
> 
> I guess that means this PR wasn't the one that introduced this problem.. Maybe an issue in the sandboxing for darwin? Or am I missing something?

I think someone forgot to update the hash of the darwin tools. It's not hard to miss this as a nix build of flutter on linux will not evaluate the source derivations to darwin. Ideally flutter could passthru a derivation to join it all just to make sure it touches all the source derivations so the hashes are updated accordingly. Can be something like `passthru.tests.srcs` maybe.

Can be something as simple as using `pkgs.writeText` joining all the src derivations to a string. It will mark those derivations as dependencies and stuff will get collected.
