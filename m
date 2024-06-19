From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Wed, 19 Jun 2024 19:06:36 +0000
Message-ID: <320597.c2179331072@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2179331072
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - the ENDBR opcodes inserted by the compiler to mark valid branch targets on x64 are NOPs on old CPUs, so it should be safe to compile this on CPUs that don't support it
> - maybe we should use `-fcf-protection=full`: https://gcc.gnu.org/onlinedocs/gcc/Instrumentation-Options.html#index-fcf-protection though the backedge CFI flag would then mean more than pac-ret

TODO. I'm currently only looking at stack-protecting features as they appear to have fewer caveats. I expect we'll end up covering forward-edge CFI with a different flag.

> - those tunables need to be enabled by default somehow

On it.
