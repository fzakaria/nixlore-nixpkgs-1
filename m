From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle: reinit at 1.0.0-rc.8
Date: Sun, 05 May 2024 17:36:19 +0000
Message-ID: <309050.c2094888831@nixpkgs.nixlore.dev>
In-Reply-To: <309050@nixpkgs.nixlore.dev>
References: <309050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309050#issuecomment-2094888831
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, my idea was to split this. `radicle-node` should contain what is strictly necessary to run a Radicle node and interact with the Radicle network. Both `rad-web` and `radicle-httpd` are nice to have, but not critical.

There also are use-cases where you don't need `rad-web`, but you *do* need `radicle-httpd`, e.g. when using their VSCode extension. This is why I would suggest to even introduce two separate packages for these components.

The binaries `radicle-node`, and `rad` go together because there's currently no point in using either of them alone, and `git-remote-rad` is IMO not worth packaging separately. So you end up with `radicle-node` as the main, but barebones, thing, and `radicle-httpd` and `radicle-web` both optional.

I'd like to prioritise `radicle-node` however, and want to land this PR without the other components. Keeping the PR smaller hopefully gets it merged faster. And the packages `radicle-cli` and `radicle-upstream` are, quite frankly, useless at the moment anyway, so even adding just `radicle-node` to Nixpkgs is an improvement.
