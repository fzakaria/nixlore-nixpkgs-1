From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Wed, 09 Jul 2025 15:03:59 +0000
Message-ID: <423262.c3053002428@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3053002428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> various git frontends like `lazygit` spend long time just to show the details

`lazygit` can be made fast with nixpkgs, see https://github.com/jesseduffield/lazygit/issues/4591.

TLDR:
- `git.log.order = default`
- Remove `--graph` from `branchLogCmd` and `allBranchesLogCmds`
- Keep local branches up2date with their remotes. ("big yellow numbers hurt!")

This works very well on a full clone, no problems.
