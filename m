From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Wed, 23 Oct 2024 16:37:15 +0000
Message-ID: <349555.c2432816788@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2432816788
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to clean up now‐unnecessary hacks in the Darwin stdenv, and apply the same change to `ld64` as @reckenrode pointed out that the same issues came up there with things like the .NET build. Will get some builds run to test that I didn’t break anything here.

I also conditionalized the patch on both the host and target platform being Darwin for maximum safety for now. Hopefully in the future we can avoid the sysroot weirdness that makes this necessary on Linux hosts entirely.
