From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Wed, 18 Sep 2024 09:32:59 +0000
Message-ID: <333702.c2357968735@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2357968735
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can’t dynamically link crates that are not prepared for this since generics don’t work through shared objects. Even caching crates for static linking is hard due to the way Cargo’s feature unification works: every combination of flags in crate or any of its dependencies results in a completely separate crate and flags are unified globally, so many builds will have a lot of totally unique crates.
