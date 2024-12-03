From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch-cargo-{tarball,vendor}: make cargoRoot argument explicit
Date: Tue, 03 Dec 2024 12:49:21 +0000
Message-ID: <361437.r2475591071@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437#pullrequestreview-2475591071
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really dislike default parameters combined with `@args`.

Those "defaults" do literally nothing, even if one would expect them to be defaults values always passed, they are not present in `@args`.

---

I know I added a default `cargoRoot` to `buildRustPackage`, but that was because the value was needed to be sent over to the fetchers.
(Note that that PR caused 0 rebuilds, because `@args` didn't contain `cargoRoot` and we only passed `cargoRoot` to FODs, which don't rebuild by default)

---

In my opinion this pattern is much more optimal:
https://github.com/TomaSajt/nixpkgs/blob/975a1c1601ea3977f8b1593cedeb9d19b6eafab5/pkgs/build-support/rust/build-rust-package/default.nix#L28
https://github.com/TomaSajt/nixpkgs/blob/975a1c1601ea3977f8b1593cedeb9d19b6eafab5/pkgs/build-support/rust/build-rust-package/default.nix#L92-L99

since it doesn't need a default value if unset.
