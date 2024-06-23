From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Write config.toml not config
Date: Sun, 23 Jun 2024 21:15:12 +0000
Message-ID: <321095.c2185325517@nixpkgs.nixlore.dev>
In-Reply-To: <321095@nixpkgs.nixlore.dev>
References: <321095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321095#issuecomment-2185325517
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix FODs aren't really designed for hashes to ever change — even if we fix all the hashes in Nixpkgs, we silently break all out of tree FODs, which means most out of tree Cargo hashes.  Justifying a FOD hash change is an _extremely_ high bar — there's a reason we have fetchpatch2.  (Generally introducing a new API with new hashes like that has fewer negative consequences.)
