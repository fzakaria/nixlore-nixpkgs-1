From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Sat, 09 Nov 2024 14:35:09 +0000
Message-ID: <354768.c2466241285@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-2466241285
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test case. It’s really helpful. 😄

I was also going to suggest checking staging-next, but I see that you have, and the SDK headers issue appears resolved. I assume that is due to the sysroot changes @emilazy made that are working their way through staging-next.

The issue with `stdbool.h` is that the `clangd` in the default environment is unwrapped. If I add `clang-tools` to the dev shell’s `packages`, it’s wrapped to interpret `NIX_CFLAGS_COMPILE`. Using that `clangd`, it can find `stdbool.h`.
