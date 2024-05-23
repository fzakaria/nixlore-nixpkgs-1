From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobang: unbreak, modernize
Date: Thu, 23 May 2024 21:08:39 +0000
Message-ID: <313729.c2128022237@nixpkgs.nixlore.dev>
In-Reply-To: <313729@nixpkgs.nixlore.dev>
References: <313729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313729#issuecomment-2128022237
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you better describe the steps you took to bump sqlx? The problem is this patch file is effectively unreviewable at face value.
> 
> Well, I just updated Cargo.toml to use sqlx 0.5.13 instead of 0.5.6, and ran `cargo check` to rebuild the lock file. I apologize that the diff is this big but apparently the sqlx people change a lot of their deps on minor version bumps 😅 I'll try to find a version that produces a smaller diff

I tried to look for a version of sqlx that produces a smaller diff, but apparently they bumped almost everything as early as version 0.5.8... Not much we can do then since Cargo doesn't support just manually overriding the version of a transitive dependency like that (the `[patch]` section does not work with crates pulled from crates.io)
