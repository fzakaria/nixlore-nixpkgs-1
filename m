From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Thu, 21 Dec 2023 13:22:48 +0000
Message-ID: <275243.r1792948438@nixpkgs.nixlore.dev>
In-Reply-To: <275243@nixpkgs.nixlore.dev>
References: <275243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275243#pullrequestreview-1792948438
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR looks good for the most part -- just a few mostly minor comments.

by-name is preferred for new packages https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package this means revert the changes in all-packages.nix and python-packages.nix and move pkgs/development/python-modules/cruft/default.nix to pkgs/by-name/cr/cruft/package.nix

there are tests included in the source but not run by the build. to run the tests add
```
nativeCheckInputs = [ python3Packages.pytestCheckHook ];
```
but it requires some module named `examples` which doesn't seem to be provided by nixpkgs, so, maybe no tests...

other changes are inline.

review guidelines taken from: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages
