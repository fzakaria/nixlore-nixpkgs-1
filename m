From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `gcc` fails to compile on linux when nixpkgs is configured to cross-compile back to the same system and `libcCross` does not contain `passthru.libgcc`
Date: Wed, 01 Nov 2023 19:19:46 +0000
Message-ID: <263040.c1789519748@nixpkgs.nixlore.dev>
In-Reply-To: <263040@nixpkgs.nixlore.dev>
References: <263040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263040#issuecomment-1789519748
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding GCC and setting `preFixupLibGccPhase` to the value that it would have had if `libgcc.nix` used the same `targetPlatform != hostPlatform` test makes the compiler build successfully.
