From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.1 -> 2.2.2, zfs_2_1: 2.1.13 -> 2.1.14
Date: Sat, 02 Dec 2023 22:24:49 +0000
Message-ID: <271328.c1837268490@nixpkgs.nixlore.dev>
In-Reply-To: <271328@nixpkgs.nixlore.dev>
References: <271328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271328#issuecomment-1837268490
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius It seems like it's worth it to add ztest to a NixOS test suite and ask upstream for/contribute more tests, but this will obviously not fix the "we need pools with history to exercise edgecases" and "we basically need dedicated test hardware" problems. 

That being said... possibly crackpot idea that may solve half of this. The idea is to make a NixOS test script that converges a handful of pools onto some state, and have disk images containing exported pools corresponding to that state be the output of the test. Then we duplicate the derivation, and have it depend on the previous test's output.

The obvious trouble here is that we'd need a derivation per iteration, which makes this really difficult, because we are eternally cursed to test a mutable filesystem developed by Sun Microsystems (RIP) using state stored in an immutable store. But it actually seems doable if the store path of one previous iteration is kept around.

I may try something like this when I've got a few free cycles, since I have a machine running a large SSD pool.
