From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Fri, 27 Dec 2024 00:46:32 +0000
Message-ID: <368177.c2563200120@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2563200120
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new concern just struck me: the `rev = ...;` line usually sits right next to the FOD hashes, which makes this migration likely to cause merge conflicts with open bump PRs and bumps in staging. This could wreak havoc on the periodic `master->staging{,-next}` merges if we do a complete treewide
