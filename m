From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Wed, 01 Jan 2025 23:23:24 +0000
Message-ID: <368672.c2567180068@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2567180068
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems unlikely to me, but I guess it depends on if the ROCm build system is doing weird things with unwrapped Clang.

Edit: Okay, it is using an unwrapped Clang. Try getting `-nostdlibinc` in the arguments, I suppose (`NIX_CFLAGS_COMPILE` if all else fails).
