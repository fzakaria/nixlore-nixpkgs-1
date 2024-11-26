From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fpc` in a derivation bypasses the linker wrapper on macOS when `sandbox = false`, resulting in link errors
Date: Tue, 26 Nov 2024 15:48:15 +0000
Message-ID: <352655.c2501216321@nixpkgs.nixlore.dev>
In-Reply-To: <352655@nixpkgs.nixlore.dev>
References: <352655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352655#issuecomment-2501216321
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to have changed, and I now also need to pass `-XR/` to `fpc` when I use it from a derivation - otherwise it passes `-syslibroot /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk` into the linker wrapper and gets `impure path `/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk' used in link`. I'll add that to the wrapper above.

(Note that because of #358328, the `fpc` in question is being built on my machine, and may not be entirely pure itself, so I don't actually know for sure whether it should be necessary - but it _seems_ like it would always make sense to avoid referencing that SDK path to keep the build pure?)
