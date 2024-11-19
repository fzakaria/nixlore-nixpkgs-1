From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Tue, 19 Nov 2024 12:26:07 +0000
Message-ID: <356862.r2445315410@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#pullrequestreview-2445315410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mixing substantive changes and formatting changes in the same commits in a treewide PR this huge is not acceptable.

Also, treewide replacements of opaque FOD hashes are among the most dangerous changes that can be made in Nixpkgs, given the existence of FOD injection attacks; just building packages doesn’t avoid that risk. I’d really like to see someone do an automated comparison of the resulting vendor directories, or at least write a script that can locally reproduce the hashes here.

Edit: Okay, it seems like the steps in the PR description may be sufficient to reproduce these commits? In that case I would really like to see someone do a full review of the script’s source code and confirm that they obtained the exact same tree after running it from a pristine state. This is the kind of change that would make it extremely easy to insert backdoors into Nixpkgs.
