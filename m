From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Wed, 23 Apr 2025 13:11:18 +0000
Message-ID: <398443.c2824255489@nixpkgs.nixlore.dev>
In-Reply-To: <398443@nixpkgs.nixlore.dev>
References: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443#issuecomment-2824255489
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> DMD is currently x86-only.

Okay, hadn't realized that.[^1] I saw it was currently marked `broken` specifically on `x86_64-darwin`, and didn't take in the `platforms` list. So technically that means that the `dmd` package here isn't even getting a chance to be affected by this yet :) Still something that will probably need to be dealt with at some point, though.

(Oh, and this does seem to still affect macOS 15.4._1_ as well.)

[^1]: I'm not that familiar with the Dlang ecosystem - I just noticed that [a game](https://lixgame.com/) I was [compiling](https://github.com/Rhys-T/nur-packages/blob/master/pkgs/lix-game/unwrapped.nix) with `buildDubPackage` started crashing when I updated my OS recently, and started trying to track it down.
