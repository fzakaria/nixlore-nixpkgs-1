From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 18:47:22 +0000
Message-ID: <411966.c2920276024@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#issuecomment-2920276024
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My $0.02 here is that the logic also has to disable regression tests, so it's a tad bit more than that. These parameters are also common in tuning guides as "you have to change these, but you also have to recompile postgres to do so" - something that Nix makes trivially easy.

In a completely ideal world, we'd have parameters like this eventually documented with docstrings, and have those appear on search.nixos.org so they're discoverable, but we unfortunately do not live in that world today.

Maybe, for now, we can eval warn if they're changed - that way users don't come to us with "this is broken" when they ought to have read the warning and are keeping both halves if it breaks.

I'm still in favor of this though, because it formalizes something people already do, although infrequently:

- https://vadosware.io/post/everything-ive-seen-on-optimizing-postgres-on-zfs-on-linux/#increasing-postgres-blocksize
- https://bun.uptrace.dev/postgres/tuning-zfs-aws-ebs.html#postgresql-block-size-and-wal-size
- https://freebsdfoundation.org/wp-content/uploads/2023/02/munro_ZFS.pdf _"Nearly all of PostgreSQL’s disk I/O is aligned on 8KB blocks, or pages. It is possible to recompile it to use a different size, but that is rarely done. This size may originally have been chosen to match UFS’s historical default block size (though note that FreeBSD’s UFS now defaults to 32KB)"_
- https://thebuild.com/presentations/xtreme-sfpug-2023-02-08.pdf _"32KB is an attractive point"_
