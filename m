From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Mon, 21 Oct 2024 13:53:51 +0000
Message-ID: <349555.c2426754636@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2426754636
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the situation is:

1. This reasoning for why this patch is harmful and requires annoying workarounds in downstream packages applies to *targeting* macOS.

2. The reasoning for why this patch is mostly doesn’t prevent any brokenness applies to *building* on macOS.

3. Theoretically, this change is backwards‐incompatible in very marginal cases where you’re running an unsandboxed build on macOS without any SDK and have Homebrew headers installed. One could construe this as a breaking change to a Release Critical Package, although I think the circumstances in which it would arise are very much not release‐critical.

Ideally, the patch should be applied based on `targetPlatform`. However, that would expose a hypothetical Linux‐to‐Darwin cross toolchain to regressions of the bugs Randy linked. I don’t know whether we care about that, especially as such toolchains don’t currently exist. Perhaps it could apply when both the host and target platform are Darwin for now to be conservative? I will go with whatever people think is best.

I would like to get this in for 24.11 because currently Rust bindgen stuff is broken on macOS and I don’t think it’s meaningfully backwards‐incompatible in a way that anyone will notice, but pinging @RossComputerGuy just in case.
