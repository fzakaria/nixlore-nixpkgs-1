From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: init at 2.3.0
Date: Thu, 11 Jan 2024 04:26:30 +0000
Message-ID: <265471.c1886222096@nixpkgs.nixlore.dev>
In-Reply-To: <265471@nixpkgs.nixlore.dev>
References: <265471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265471#issuecomment-1886222096
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took another stab at packaging the glauth-sqlite plugin, and I got it working! Kind of.

Code is here:
- https://github.com/leroycep/glauth
- https://github.com/leroycep/glauth-sqlite

Changes:
- I used `gomod2nix` to build the packages: https://github.com/nix-community/gomod2nix
- I targeted master/main instead of v2.3.0
- I made sure `glauth-sqlite` depended on the same versions for all of the packages by manually editing it's `gomod2nix.toml` to match the one for `glauth`
- [I set buildFlags to include `-buildmode=plugin`](https://github.com/leroycep/glauth-sqlite/blob/43fc8b29722916a418e96527d7afbdfcf708a705/default.nix#L12) and ignored the subsequent deprecation warnings
- [I set `glauth-sqlite` to build the subpackage `sqlite.go`](https://github.com/leroycep/glauth-sqlite/blob/43fc8b29722916a418e96527d7afbdfcf708a705/default.nix#L14)

The plugin actually loads in without an error about version mismatches!

Now it's only "kind of" working because I haven't got it to answer requests with data from the sqlite database. That might be from misconfiguration; it will take more testing to figure it out.
