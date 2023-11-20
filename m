From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nickel
Date: Mon, 20 Nov 2023 21:11:18 +0000
Message-ID: <268777.c1819809145@nixpkgs.nixlore.dev>
In-Reply-To: <268777@nixpkgs.nixlore.dev>
References: <268777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268777#issuecomment-1819809145
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the upgrade from `1.2.2 -> 1.3.0` is not the cause.

Building with `rustPlatform.buildRustPackage.override { stdenv = llvmPackages_11.stdenv; })` fixes the issue so it's definitely something to do with the upgrade to LLVM 16.
