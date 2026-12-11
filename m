From: "isaacthekind" <isaacthekind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blst: build portable
Date: Fri, 11 Dec 2026 17:23:11 +0000
Message-ID: <600175.c7628744029@nixpkgs.nixlore.dev>
In-Reply-To: <600175@nixpkgs.nixlore.dev>
References: <600175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600175#issuecomment-7628744029
X-GitHub-Login: isaacthekind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, `build.sh` turns on ADX instructions whenever the build machine's `/proc/cpuinfo` lists `adx` ([build.sh#L99](https://github.com/supranational/blst/blob/master/build.sh#L99)), so the output depends on whichever builder ran it. A build from a newer builder then dies with an illegal instruction on a processor without ADX, such as Westmere. We hit it on our CI runner, which runs on Westmere: `aiken check` crashed in blst's ADX code, and a pairing program linked against this package dies the same way under `qemu-x86_64 -cpu Westmere` until the flag is set. `-D__BLST_PORTABLE__` checks for ADX at runtime instead, which is the fix blst's [README](https://github.com/supranational/blst#platform-and-language-compatibility) suggests for that crash.
