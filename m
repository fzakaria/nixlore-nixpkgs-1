From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix: neovim treesitter grammar error
Date: Sat, 17 Aug 2024 16:53:13 +0000
Message-ID: <335422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335422
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses issue https://github.com/NixOS/nixpkgs/issues/332580

Revert to https://github.com/NixOS/nixpkgs/pull/321550

It was finding the queries before this change was made.

Adding them to where you would expect throws an error.

Removing them again afterwards during the build process fixes the error.

It is weird, but that at least seems pretty clear to me. I would very much like to know how it currently is finding the ones that we have right now before trying to copy them in somewhere that causes issues.

Opening this as a draft so that if the decision is made to revert, all that needs to be done is accept it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/335422
base-commit: d8c8d5c8472d830f3ad689d98c5e923561834287
