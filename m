From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: make `serverSettings.db_path` writeable
Date: Mon, 08 Jul 2024 02:11:22 +0000
Message-ID: <323676.c2212848556@nixpkgs.nixlore.dev>
In-Reply-To: <323676@nixpkgs.nixlore.dev>
References: <323676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323676#issuecomment-2212848556
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into this further, this is more complicated than it seems. Additional work needs to be done with regards to `BindPaths` and `BindReadOnlyPaths`. At present the PR doesn't include the directory which houses the DB, which causes issues with the database lock.
Additionally, I found in my testing that adding the directory housing the database could fail if it coincided with a directory in `BindReadOnlyPaths` due (I believe) to the merge function [here](https://github.com/NixOS/nixpkgs/blob/ee8eb92f6be813b1ade668391cebd6e0123c058c/nixos/modules/services/security/kanidm.nix#L16)

TL;DR this is still a WIP, I aim to talk with upstream and sort this out when I've finished some other work.
