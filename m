From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-melt: bump deps harder to fix rust 1.80 build
Date: Fri, 16 Aug 2024 11:21:12 +0000
Message-ID: <335060.c2293324093@nixpkgs.nixlore.dev>
In-Reply-To: <335060@nixpkgs.nixlore.dev>
References: <335060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335060#issuecomment-2293324093
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



**Update:** this is not the correct understanding, see later comments.

> > one also needs to increment the semver spec in `Cargo.toml`.
> 
> Do you understand why? To me this seems to contradict the [Cargo documentation](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#specifying-dependencies-from-cratesio)

I was also confused, but then I took a closer look at the documentation, and it does say that:

> An update is allowed if the new version number does not modify **the left-most non-zero number** in the major, minor, patch grouping.

This feels like bad design to me :rofl: In particular, we have:

https://github.com/NixOS/nixpkgs/blob/0766e419f46b793a1e952d6a50bfa9a40bf7a353/pkgs/tools/nix/nix-melt/0001-fix-build-for-rust-1.80.patch#L193-L205

Namely the `time` crate version before the update is, inconveniently, `0.3.20` with a trailing zero, so a `cargo update` will only bring it up to `0.3.2*`, never to `>=0.3.35`.
