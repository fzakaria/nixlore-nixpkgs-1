From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: remove -arch from cc/ld wrapper
Date: Sun, 10 Nov 2024 13:23:27 +0000
Message-ID: <354511.c2466734755@nixpkgs.nixlore.dev>
In-Reply-To: <354511@nixpkgs.nixlore.dev>
References: <354511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354511#issuecomment-2466734755
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply! We’ve tested that basic Darwin–Darwin cross still works on this branch, and looking at [the `ld64` source code](https://github.com/apple-oss-distributions/ld64/blob/ld64-951.9/src/ld/Options.cpp#L6788-L6843) it seems it infers the default architecture from the format of its input files rather than the platform it’s running on or anything like that. So I think that hopefully we should be good to land this, as any invocation that doesn’t result in a default being computed would presumably fail with the Xcode toolchain anyway.
