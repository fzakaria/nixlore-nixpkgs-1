From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: 0.11 -> 0.12
Date: Fri, 29 Dec 2023 17:44:23 +0000
Message-ID: <276099.c1872241732@nixpkgs.nixlore.dev>
In-Reply-To: <276099@nixpkgs.nixlore.dev>
References: <276099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276099#issuecomment-1872241732
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An error compiling a dependency is currently blocking:
> 
> ```
> error: couldn't read /build/iroh-0.12.0-vendor.tar.gz/watchable/src/.crate-docs.md: No such file or directory (os error 2)
>  --> /build/iroh-0.12.0-vendor.tar.gz/watchable/src/lib.rs:1:10
>   |
> 1 | #![doc = include_str!(".crate-docs.md")]
>   |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> ```

It looks like `.crate-docs.md` in this `watchable` crate used by v0.12.0 for some reason gets filtered out by the `rustPlatform.fetchCargoTarball` logic which calls `cargo vendor` (I ran `cargo vendor` manually for `watchable` and that `.crate-docs.md` file is missing in the resulting vendored folder). `.crate-docs.md` **is** in the published package for `watchable` though and since `rustPlatform.importCargoLock` doesn't use `cargo vendor` the build seems to work if you switch to that. It's also nice to switch to this so a hash for the dependencies doesn't need to be manually specified anymore. Putting working code in separate comment.
