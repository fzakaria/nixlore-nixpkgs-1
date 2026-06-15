From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Mon, 15 Jun 2026 14:39:39 +0000
Message-ID: <326306.c4709071645@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#issuecomment-4709071645
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an update on this? or has this effort been discontinued?

No update from my side.

The problem is that this builds on the ensureUsers option which is a fragile foundation and the postgres module maintainers (understandably) don't want more to be be built upon it.

Either that foundation needs to be re-done from the ground up (declarative users) or someone needs to show that this particular change will not cause unforeseen breakages and associated maintenance burden in the future.

I personally think that this change is simple enough to not not suddenly explode given that all it does is to unconditionally change the password attribute for each ensured user but I don't have the experience to judge whether that is actually true.
