From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.4
Date: Wed, 28 Aug 2024 12:23:37 +0000
Message-ID: <334626.c2315179362@nixpkgs.nixlore.dev>
In-Reply-To: <334626@nixpkgs.nixlore.dev>
References: <334626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334626#issuecomment-2315179362
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package update is still too hacky for my taste. But I was not sure how the Nix idiomatic way is to approach this problem:

chipsec adds a file to the installation (`chipsec/library/module_ids.json`) which must be writable.

Currently, I solved this by adding commands to the program wrapper to create this file in a location in `/var/lib` based on an initial one, and adding a symbol link to avoid having to add additional patches.

@JohnAZoidberg @erdnaxe: Do you know a more elegant way to implement this?
