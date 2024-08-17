From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Sat, 17 Aug 2024 05:40:41 +0000
Message-ID: <333702.c2294637437@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2294637437
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should say: I don’t expect the Rust package set to be *small*, necessarily. I’m sure it will still take up a meaningful portion of the repository, even as we will be able to get rid of the `Cargo.lock` files (which will help a lot in terms of making it scale and avoiding unsustainable levels of growth). The fact is that there is just a lot of Rust code out there and we package a sizeable portion of it. The manually‐maintained Python package set is also pretty huge, and after all, Nixpkgs is close to 100% package definitions by weight; package definitions are what it exists for!

The hope is that we will get a less *redundant* package set, deduplicating versions where possible instead of vendoring entirely separate lock files, while gaining insight into dependency trees for all packages rather than hiding them behind opaque FODs, and allowing the Rust package maintenance to scale better by being able to apply patches, version bumps, and build tweaks on a per‐crate basis. It remains to be seen exactly how it will pan out, but I am optimistic that we will get much more value out of it than we currently do from the space we spend on `Cargo.lock` files.

In any case, there will definitely not be one huge file prone to merge conflicts. In that sense, this issue is pretty badly named. (I just find One Big Lock File funny, and can’t think of a particularly good title.)
