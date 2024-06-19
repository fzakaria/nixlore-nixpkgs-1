From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Wed, 19 Jun 2024 18:51:45 +0000
Message-ID: <320597.c2179313930@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2179313930
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, there are a few considerations here:
- the ENDBR opcodes inserted by the compiler to mark valid branch targets on x64 are NOPs on old CPUs, so it should be safe to compile this on CPUs that don't support it
- maybe we should use `-fcf-protection=full`: https://gcc.gnu.org/onlinedocs/gcc/Instrumentation-Options.html#index-fcf-protection though the backedge CFI flag would then mean more than pac-ret 
- those tunables need to be enabled by default somehow. It looks like none of the intermediate builds ran with them enabled.
