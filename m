From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Sat, 26 Apr 2025 14:47:45 +0000
Message-ID: <391728.c2832282846@nixpkgs.nixlore.dev>
In-Reply-To: <391728@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#issuecomment-2832282846
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for fixing! I think you forgot to add the `defined(__INO64_T_TYPE)` guard to the header too? (look at the previous hunk in the patch). otherwise it looks correct to me... I'm not sure what's the best way to detect whether the libc participates in the 2038y proofness design or not, but since glibc is the only participant I'm aware of, I guess `__INO64_T_TYPE` is just as good as any other glibc internal define.

okay it isn't 100% correct, as it would IIUC still fail when building with `USE_LFS=n` (which would be weird to touch when building with musl anyway, but it might still trip some folks).

but I'm still confused... the code was using `__ino_t` even before my patch, so it couldn't possibly build outside of glibc, at the very least for 32-bit platforms? am I missing something here? do we only test/care about musl builds with 64-bit platforms?
