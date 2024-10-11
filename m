From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] percona: update packages, init 8.4
Date: Fri, 11 Oct 2024 13:39:31 +0000
Message-ID: <346027.r2362838217@nixpkgs.nixlore.dev>
In-Reply-To: <346027@nixpkgs.nixlore.dev>
References: <346027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346027#pullrequestreview-2362838217
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The changes are looking good and the packages build for me.

Two things however:

* Should we also update the list of percona packages in `nixos/tests/mysql/common.nix` to match our current naming scheme? I'd suggest to just do `percona-server_8_0` and `percona-server_8_4` there (and `percona-server_8_5` when it gets out - or 9_0 or whatever the next one will be).
* Also, I have one request about the commits themselves: I see that you've renamed files in the commits and then changed the imports in another commit (the rework naming part). This has the downside that there are some commits where percona doesn't evaluate which has the potential of making bisects unnecessarily hard. Can you please make sure that if you rename a file in a commit, the import of the file also gets changed already?
