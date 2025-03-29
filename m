From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sat, 29 Mar 2025 18:45:55 +0000
Message-ID: <394012.c2764055388@nixpkgs.nixlore.dev>
In-Reply-To: <394012@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#issuecomment-2764055388
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For out of tree this means people will get an eval warning and a FOD hash mismatch error.

Not unless I misunderstand the situation: if they have a hash from Rust 1.83 in their store, it will silently be used. That’s why the current state is dangerous and we need to do this: silently invalidating FOD hashes without changing names does not work. We will be giving a dangerous reproducibility problem to basically every out‐of‐tree Rust package on the 25.05 upgrade. That’s not a better compatibility story than dropping the footgun. I don’t think the warning is enough, since if they follow it then it’s the same as a hard error, and if they don’t then things are just as bad.

In general we should just really not ever let a FOD with the same name change hash. It’s the worst kind of error because detecting it depends on the state of your environment; that’s why we did the mass migration in the first place. A guaranteed error like this PR causes is much better.
