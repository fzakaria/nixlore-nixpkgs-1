From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: add `zerocallusedregs` hardening flag, add `pkgsExtraHardening` package set
Date: Mon, 18 Dec 2023 00:35:49 +0000
Message-ID: <274089.c1859351131@nixpkgs.nixlore.dev>
In-Reply-To: <274089@nixpkgs.nixlore.dev>
References: <274089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274089#issuecomment-1859351131
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've nerd-sniped myself into implementing the per-platform `hardeningUnsupportedFlags`. I've been reliably informed that a compiler's target is effectively fixed when it is `cc-wrapper`'ed, so we don't have to worry about e.g. runtime target detection, even for compilers like clang that are multi-target by nature.

I've explained more in the commit message, but this adds a new passthru attr, `hardeningUnsupportedFlagsByTargetPlatform`, to the affected clang derivations. Using a new attribute for this allows more straightforward overriding patterns, and continues to support `hardeningUnsupportedFlags` as long as the "innermost" `hardeningUnsupportedFlagsByTargetPlatform` implementation falls back to the package's `hardeningUnsupportedFlags` however it sees fit.

Tested successful bootstrap of `pkgsExtraHardening` on macos 12 x86_64 & nixos x86_64 `pkgsLLVM.pkgsExtraHardening` (and `pkgsLLVM.pkgsStatic.pkgsExtraHardening`)
