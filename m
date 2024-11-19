From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fpc` in a derivation bypasses the linker wrapper on macOS when `sandbox = false`, resulting in link errors
Date: Tue, 19 Nov 2024 01:38:47 +0000
Message-ID: <352655.c2484526915@nixpkgs.nixlore.dev>
In-Reply-To: <352655@nixpkgs.nixlore.dev>
References: <352655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352655#issuecomment-2484526915
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also seems to affect the binary version of `fpc` when building the main one from source. (`fpc` doesn't seem to be in the official `cache.nixos.org` for Darwin after some recent change, so my workflow ends up trying to build it too, and getting those same link errors.)

**Edit**: Or maybe not - it seems to have gotten the same link errors with `sandbox = true` somehow. I'll have to investigate.

**Edit 2**: Yeah, the `fpc` derivation seems to be [getting the exact same link error](https://hydra.nixos.org/build/278531725) on hydra.nixos.org now. Which would explain why it wasn't cached, but on the other hand, it seems like it's getting that error for a different reason, since `sandbox = true` doesn't fix it here.
