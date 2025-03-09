From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim_lk: failed to parse output of nix-prefetch-git
Date: Sun, 09 Mar 2025 10:29:57 +0000
Message-ID: <383283.c2708786485@nixpkgs.nixlore.dev>
In-Reply-To: <383283@nixpkgs.nixlore.dev>
References: <383283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383283#issuecomment-2708786485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that nix-shell sets `$TMPDIR` to a directory without creating it, and `nix-prefetch-git` can't deal with that. https://git.sr.ht/~ehmry/nim_lk/commit/cf348716314d311c9a6fa24e773846bf04ed814c
