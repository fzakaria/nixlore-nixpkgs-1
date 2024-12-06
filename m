From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Fri, 06 Dec 2024 02:10:42 +0000
Message-ID: <355973.c2521933376@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2521933376
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> It's currently just a string search and replace, might be tricky to implement.

I experimented with applying this treewide and it was as simple as `sed -i 's@rev = "refs/tags/@tag = "@'`. Though sometimes this can trigger an eval failure, because one can use `src.rev` somewhere inside the package file (see `python3Packages.pluggy`)

Also this often generates `tag = "${version}";` which is not that big of an issue and can be fixed with another sed
