From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Thu, 22 May 2025 13:06:33 +0000
Message-ID: <395991.r2861158504@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#pullrequestreview-2861158504
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Is there anything blocking this?

I was keen to wait for 25.05 to branch off, but that's done now.

However, IMO this is a backwards incompatibility, albeit a subtle one. Therefore it should have a release note in [doc/release-notes/rl-2511.section.md](https://github.com/NixOS/nixpkgs/blob/b72ff2f539d8bded23cbf152ad15189a99306025/doc/release-notes/rl-2511.section.md?plain=1#L12).

Ideally something that explains:

1. what was changed (`-u` -> `VIMINIT`)
2. why it was changed (support `vim.o.exrc`, anything else?)
3. why it is backwards incompatible (less "pure"; more things are sourced from default config locations; maybe list examples, or better yet, a canonical list of things that are now sourced that weren't before?)
4. how users can restore the old behaviour (using `-u` themselves in `wrapperArgs`)
