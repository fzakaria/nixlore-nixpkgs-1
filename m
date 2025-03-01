From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trivalent Browser (previously known as hardened-chromium)
Date: Sat, 01 Mar 2025 00:16:45 +0000
Message-ID: <352131.c2691756568@nixpkgs.nixlore.dev>
In-Reply-To: <352131@nixpkgs.nixlore.dev>
References: <352131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352131#issuecomment-2691756568
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if it's eventually going to be packaged inside nixpkgs, then it should closely follow what upstream does, just tracking the latest version isn't enough.

~~Executable should be wrapped with hardened_malloc preloaded (unless the patches already make it so that it links against it).~~

~~It should be integrated inside `security.chromiumSuidSandbox` because Trivalent is meant to use SUID sandbox on secureblue.~~ actually that's not the case, read below

It should be built with LLVM, with all hardening options that are present in official builds.

...and there's probably lots of other stuff that upstream does and what we should do to actually call this Trivalent
