From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Thu, 23 Nov 2023 21:14:42 +0000
Message-ID: <268774.c1824906916@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774#issuecomment-1824906916
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Throwing my comment into the ring: I think having an explicit `PageSize` value set in a `buildGraalvmNativeImage` would be a good move, instead of relying on the default behavior of `PageSize=0`.

Given everything that @diegobfernandez I would be fine having this set directly in `buildGraalvmNativeImage` too, however only in `aarch64-linux` systems because I think it is better to let macOS binaries be build with their default `PageSize` (that will be 64k in this case, since I imagine this is the the default in `aarch64-darwin`).
