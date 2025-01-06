From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich upgrades might fail because of pgvectors indices
Date: Mon, 06 Jan 2025 18:51:05 +0000
Message-ID: <367967.c2573711735@nixpkgs.nixlore.dev>
In-Reply-To: <367967@nixpkgs.nixlore.dev>
References: <367967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367967#issuecomment-2573711735
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or more likely, this upgrade changed the default Postgres version.
The default Postgres version did change, but I did not upgrade Postgres on this VM. NixOS selects the Postgres version based on the state version, and I have not changed mine: https://github.com/NixOS/nixpkgs/blob/cbd8ec4de4469333c82ff40d057350c30e9f7d36/nixos/modules/services/databases/postgresql.nix#L542-L546

Reading your comments and thinking about how plugins *might* work in Postgres and in the Docker variant (I have found no doc to back my idea up), could it be that `ALTER EXTENSION vectors UPDATE;` was the actual important line and that the Postgres docker image does already executes that on launch, but NixOS does not?
