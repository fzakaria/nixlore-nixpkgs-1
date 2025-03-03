From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.python3 (aarch64-darwin)
Date: Mon, 03 Mar 2025 06:32:25 +0000
Message-ID: <385670.c2693402473@nixpkgs.nixlore.dev>
In-Reply-To: <385670@nixpkgs.nixlore.dev>
References: <385670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385670#issuecomment-2693402473
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj While 100% static binaries aren't possible on macOS, generally it's possible to statically link against everything except libSystem.dylib, which is what that ticket says. Static compilation in general using `pkgsStatic` works fairly well on darwin, so I don't think there's much reason why python shouldn't work just the same, but for some reason the way the C compiler is being invoked causes the configure script to think it's not able to produce binaries. I'm wondering if `-static` is being passed, which is only to be used for compiling the kernel on macOS.
