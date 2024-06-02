From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Sun, 02 Jun 2024 22:07:12 +0000
Message-ID: <316496.c2144036388@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#issuecomment-2144036388
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, I only checked styling. While trying to do review build and it failed because you missed callPackage in https://github.com/NixOS/nixpkgs/blob/cfe7b424a34114f7140537c2f4c6deb45863d27a/pkgs/top-level/all-packages.nix#L39124
And that's why it won't be built.

That being said, new packages should be added in `/pkgs/by-name/<first 2 letters of the package name>/<package name>/package.nix`.  And you don't need to add callPackage function because it's loaded automatically by looking for package.nix.

So in your case it should be `pkgs/by-name/ep/epson_201601w/package.nix` (I might be wrong about that one, but nixpkgs team will correct me)

Another note is that nixpkgs uses atomic commits ([here's a great article about it](https://www.aleksandrhovhannisyan.com/blog/atomic-git-commits/)), so for this PR it should only have two commits:
1. maintainers: add asandikci (Must be first commit)
2. epson_201601w: init at 1.0.1 (Must be second commit or build is going to fail on git biscuit)

Just `git rebase -i` and squash epson_201601w: init at 1.0.1, resolved reviews and new commit

Here's a link where you could learn about it https://www.freecodecamp.org/news/git-squash-commits/

Sorry for my bad English, but I hope it's understandable :).
