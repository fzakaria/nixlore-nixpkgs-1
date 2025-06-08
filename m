From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: fix running in tmux
Date: Sun, 08 Jun 2025 14:30:33 +0000
Message-ID: <410901.c2954109523@nixpkgs.nixlore.dev>
In-Reply-To: <410901@nixpkgs.nixlore.dev>
References: <410901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410901#issuecomment-2954109523
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR, I think the replacement of ncurses by a copy of notcurses vendored by upstream was not noticed at all.

Now, we have two alternatives:
- keep the vendored notcurses with lnav-specific patches
- patch nixpkgs notcurses with the lnav specific patches to stop vendoring

The core of the problem is that the patch was not accepted upstream for some reason https://github.com/dankamongmen/notcurses/issues/2736#issuecomment-2673414042

Note that lnav vendor quite a lot of stuff, for example yamlpp, and I have tried unvendoring some of them but without success, either they are patched or with a very different version.
