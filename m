From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove unnecessary store references
Date: Mon, 24 Jun 2024 12:55:48 +0000
Message-ID: <322025.c2186517728@nixpkgs.nixlore.dev>
In-Reply-To: <322025@nixpkgs.nixlore.dev>
References: <322025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322025#issuecomment-2186517728
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this change is tangential to splitting the outputs. In particular, it nukes all store references in the recorded build information (CONFIGURE_ARGS, lib/pgxs/src/Makefile.global, etc) so that the output does not reference build inputs.

Right. And my point is that those references **should be in the pgxs Makefile**. This file is used to build extensions - and building extensions should happen with the same tools used to build PG itself.

Right now it's a problem to have those references, because we don't have split outputs. But once we have the `dev` output split cleanly, it's totally fine to have them in there - as long as the default and lib outputs are kept clean.
