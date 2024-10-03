From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakapi: add database options; gate db creation behind database.createLocally
Date: Thu, 03 Oct 2024 14:59:40 +0000
Message-ID: <341176.c2391646828@nixpkgs.nixlore.dev>
In-Reply-To: <341176@nixpkgs.nixlore.dev>
References: <341176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341176#issuecomment-2391646828
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, Wakapi *can* be configured to talk to Postgresql over a Unix domain socket with peer auth. There's a `db.DSN` config option that can be given something like `postgres://wakapi@/wakapi?host=/run/postgresql`. This is undocumented/underdocumented, but was put in explicitly to allow peer auth: https://github.com/muety/wakapi/issues/423

The effect is that the host auth line that we're adding to the postgresql config via this module may be redundant.
