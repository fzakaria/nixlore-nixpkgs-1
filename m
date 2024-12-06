From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils+patchelf: Upcoming incompatibility that already affects Fedora
Date: Fri, 06 Dec 2024 09:47:48 +0000
Message-ID: <362211.c2522686057@nixpkgs.nixlore.dev>
In-Reply-To: <362211@nixpkgs.nixlore.dev>
References: <362211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362211#issuecomment-2522686057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently stuck on an old patchelf version as well. I believe https://github.com/NixOS/patchelf/pull/544 addresses most part of it. However the bigger issue with patchelf maintenance is that no matter how many regression test you add with every change you do, there is always something breaking in nixpkgs. I added issue to remove patchelf from stdenv, which would greatly help development: https://github.com/NixOS/nixpkgs/issues/362353 as it would remove the testing scope. All in all, not a very fun task to do, especially if you have to fix issues that only every happen in a nix build, and would require an `stdenv rebuild` to debug.
