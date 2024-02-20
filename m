From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sopwith: init at 2.3.0
Date: Tue, 20 Feb 2024 12:12:41 +0000
Message-ID: <290116.r1890254546@nixpkgs.nixlore.dev>
In-Reply-To: <290116@nixpkgs.nixlore.dev>
References: <290116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290116#pullrequestreview-1890254546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. there are some things required before it can be ready to merge.

1. remove all of the white space changes made to maintainers.nix
2.  new packages need to be added to [by-name](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories) hierarchy. this means move pkgs/games/sopwith/default.nix -> pkgs/by-name/so/sopwith/package.nix
3. fix the review comments
4. verify build `nix-build -A sopwith` from nixpkgs root dir
5. fix commit messages to use the  [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
briefly, you'll need two commits contained in this PR. one which adds you to the maintainers, and another which adds the new package. it will look like:
    - `maintainers: add evilbulgarian`
    - `sopwith: init at 2.3.0`
