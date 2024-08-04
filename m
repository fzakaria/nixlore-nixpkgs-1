From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Sun, 04 Aug 2024 16:38:39 +0000
Message-ID: <331173.c2267600460@nixpkgs.nixlore.dev>
In-Reply-To: <331173@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#issuecomment-2267600460
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 331173` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 6 packages failed to build:
> 32 packages built:

Hmm, so these 3 failing packages have all been masked previously from even attempting a build. They all depend either directly or transitively on `tree-sitter-languages` which depends on `tree-sitter0_21`. Thus, they previously weren't even trying to build.

`browsr` build failure is due to a build failure in python312Packages.pymupdf and is not related to these changes.

`textual-paint` was masked by a dependency on [`python312Packages.textual`](https://github.com/NixOS/nixpkgs/pull/332289) which relied directly on `tree-sitter-languages`. But it hard includes its dependencies to outdated versions with internal Python overrides. These include the version of textual that it pulls in, and a build failure in [its internally pinned version of pillow](https://github.com/NixOS/nixpkgs/blob/db15d08107b2ce2e83d49240e9d5dfa5709ec974/pkgs/applications/graphics/textual-paint/default.nix#L12). I will see about creating a separate update for textual-paint once the textual update is merged in.


`python312Packages.graphrag` depends on a version pin of textual and thus isn't building. Once my textual update is merged, I will attempt to get graphrag updated as well. The version in master is currently out of date.
