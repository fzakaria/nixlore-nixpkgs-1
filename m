From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduwuit: fix x86_64-darwin
Date: Sat, 02 Nov 2024 09:25:31 +0000
Message-ID: <352911.c2452932940@nixpkgs.nixlore.dev>
In-Reply-To: <352911@nixpkgs.nixlore.dev>
References: <352911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352911#issuecomment-2452932940
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check build failure below?

The build failure in ofborg is just a timeout. It built rocksdb and conduwuit just fine and then cancelled the checkPhase because it took longer than 60min to build the tests.

Building again on a different machine (M1 Max, building x86_64 through Rosetta) right now to see how long it takes there.

Edit: Build phase of conduwuit took 9min and check phase 6min14sec, not sure why ofborg would hang on building the tests in check phase.
Edit 2: On second look, the 60min timeout in OfBorg applies to the whole derivation. As the build phase of conduwuit already takes 45min there, of course there isn't enough time left to build the tests for the check phase in OfBorg, so this likely will never pass with the current timeout.
