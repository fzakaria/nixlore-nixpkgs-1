From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Fri, 04 Jul 2025 19:06:25 +0000
Message-ID: <300740.c3037081222@nixpkgs.nixlore.dev>
In-Reply-To: <300740@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#issuecomment-3037081222
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured out what caused the problem! By default, `mkDerivation` uses `strip` operations for all binaries in `$out/bin`, what caused `$out/bin/Setup.e32` file to become stripped and lose some crucial parts which must be copied to resulting installer executable. Adding `dontStrip = 1` fixes the problem.

Created a PR for you https://github.com/NixOS/nixpkgs/pull/422488
