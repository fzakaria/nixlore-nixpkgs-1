From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: does not respect postPatch.
Date: Wed, 09 Apr 2025 18:33:18 +0000
Message-ID: <397337.c2790600963@nixpkgs.nixlore.dev>
In-Reply-To: <397337@nixpkgs.nixlore.dev>
References: <397337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397337#issuecomment-2790600963
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildRustPackage` builds the deps archive before building the program in question. To make it work with an external lockfile (whether the upstream has it or not), pass it to `cargoLock.lockFile` and get rid of `cargoHash`.
