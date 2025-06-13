From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: 0.24.1->0.25.0
Date: Fri, 13 Jun 2025 19:22:46 +0000
Message-ID: <416487.c2971411267@nixpkgs.nixlore.dev>
In-Reply-To: <416487@nixpkgs.nixlore.dev>
References: <416487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416487#issuecomment-2971411267
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This builds (locally) without changing the hash, so something is wrong..

see https://discourse.nixos.org/t/why-wouldnt-the-sha256-hash-change-when-fetching-from-a-different-url-when-updating-a-package/11745/3

i encountered the same issue on my local machine when i upgraded my local vuetorrent pkg (i have a local one which use prebuild binary instead of building from source). I would update only the `version` field (which i see you did in [this](https://github.com/NixOS/nixpkgs/commit/f07fd9cad5bbe5b5f951e0270654162e96adc9b4) old commit). It should intuitively download the new binary and complain of hash mismatch, but would build without failing the hash.

i think replacing the hash with `lib.fakeHash` fixed it and it threw that error, thus i was able to get the correct hash. I don't remember now exactly how i fixed it

Edit: i can see you already fixed it. What was your solution?
Edit 2: nvm, `lib.fakeHash` was the solution for me.
