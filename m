From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swapview: 0.1.0 -> 0.1.0-unstable-2023-12-03; useFetchCargoVendor
Date: Sun, 26 Jan 2025 21:01:44 +0000
Message-ID: <376978.c2614589664@nixpkgs.nixlore.dev>
In-Reply-To: <376978@nixpkgs.nixlore.dev>
References: <376978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376978#issuecomment-2614589664
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchCargoVendor` uses a FOD fetcher written specifically for Nixpkgs with as simple and fixed a format as possible; most of the complexity of assembling the vendor directory is moved into a non‐FOD derivation that we can change freely without breaking FOD hashes.

The Cargo change is something to do with `Cargo.lock`s being included in dependency packages when they weren’t previously. Having FOD hashes break en masse is not really okay, which is why it’s always a bit dodgy to rely on complex third‐party language tooling in FODs. `fetchCargoVendor` avoids this pitfall recurring; if we ever need to change the format, we can roll a v2 ourselves and keep backwards compatibility with existing hashes. Supporting Git dependencies is just a bonus in the context of this crisis.

(The discussion has taken place mainly in the Staging room on Matrix, as that is where it first came up that the Rust update currently queued in `staging` would break every existing hash.)
