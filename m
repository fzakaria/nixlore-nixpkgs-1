From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 08:42:33 +0000
Message-ID: <314440.c2136869292@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2136869292
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, though not being used to Rust packaging I went to the most expedient in this PR. I think the splitting can go in another PR, I'll amend this PR to introduce `services.radicle.httpd.{enable,package}`.

There even is talk to move `radicle-httpd` (and I guess also `rad-web`) into a separate repo. When that happens, at the latest, the justification for the split would be more obvious. I wanted to anticipate this, and keep the changes to Nix users at a minimum (fomr `radicle-cli` to `radicle-node`, and then to  `radicle-web` is a bit noisy).

Then there's also the question whether it should be `services.radicle-{httpd,node}.*` or `services.radicle.{httpd,node}.*`. I don't know whether there is a clear policy. For example, there is `services.buildbot-{master,worker}` but also `services.salt.{master,minion}`.

> @lorenzleutgeb, no hurry, thanks to the team for making such a promising tool, and thanks to you for pushing its integration into Nixpkgs, that's what caught my attention over it. I'm not sure I'll commit to using radicle yet due to the "high" level of network I/O and CPU cycles it seems to require to run in sync with the public peers. But the tool is young, so maybe it will get lightweight enough for me at some point. In any case I'm adding myself as a maintainer for now to keep being notified if some help is needed in the future for that service.

Sweet! Yeah, there was some breakage in the protocol recently, and a nodes are now announcing the version they are running, to make upgrades smoother.

Note that high I/O and CPU is being worked on:
 - https://radicle.zulipchat.com/#narrow/stream/369873-support/topic/high.20CPU.20use.20while.20disconnected.20from.20network
 - https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/patches/c354a9e6792bf3aa42c42e6ba7ee628b04c802ae
