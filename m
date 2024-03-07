From: "scoiatael" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.0 -> 1.1.1
Date: Thu, 07 Mar 2024 19:23:01 +0000
Message-ID: <293731.c1984263030@nixpkgs.nixlore.dev>
In-Reply-To: <293731@nixpkgs.nixlore.dev>
References: <293731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293731#issuecomment-1984263030
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @scoiatael is there away to have nix pick the `src` as is and convert the `Src` to `src~nix~case~hack~1`?

if I read https://github.com/NixOS/nix/commit/276a40b31f631c188d6dcbdf603a738e1380ff74#diff-c304dc8febdd19002dc22cb044b0319a34775d5cba32522ade0ad38cfd89bf60R246-R256 correctly it's not likely - looks like it's based on file order in the archive. But I don't know nix enough to say that there are no better language constructs to deal with it.

But the change I propose should work for all cases - on case sensitive filesystems `src*` should expand to `src` and on macOS it will expand to `src~nix~case~hack~1`. @Vonfry do you need me to submit a patch to configure script?
