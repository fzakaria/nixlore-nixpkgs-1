From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Sun, 31 Dec 2023 12:12:49 +0000
Message-ID: <275214.c1872933762@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1872933762
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we introduced `sourceProvenance` we deliberately didn't mark bootstrap packages as binary because it would cause so much noise like this.

If we're marking bootstrap packages as binary, then technically we should also mark stdenv's bootstrap-tools, and then _everything_ will be disabled for non-allownonsource users.

In the original design I had some ideas around ways of special-casing bootstrap binaries, but I thought people's interest in expanding `sourceProvenance` coverage had reached capacity (See unreviewed PRs like #179845). If people are ready to have that discussion I'd be glad to have it, but in the meantime I think marking packages like this is too disruptive.
