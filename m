From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: drop superfluos git-http-backend
Date: Sun, 11 Aug 2024 16:32:54 +0000
Message-ID: <332977.c2282813721@nixpkgs.nixlore.dev>
In-Reply-To: <332977@nixpkgs.nixlore.dev>
References: <332977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332977#issuecomment-2282813721
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This hints at a permission issue that wasn't previously visible.

Yeah, having read permissions is not enough anymore, “cgit” owning as group is not enough, “cgit” needs to own it as a user. Otherwise, it hits “dubious ownership in repository” and that leads to 500.

My solution to still keep those still under ownership of my user was `[safe]  directory = *` under `$GIT_PROJECT_ROOT/.gitconfig`.

---

Closing this as I have no time to enhance it myself, but leaving suggestions:
- It should either assert or set `cfg.settings.enable-http-clone` to `0`. To raise awareness of cgit not being used for this function;
- It should be toggle-able (having the option listed would also help to raise awareness);
- Ownership as the group or reading-only permission should be enough, out-of-box.
