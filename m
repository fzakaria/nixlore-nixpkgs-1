From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tidalapi: fix build error; python3Packages.mpegdash: init at 0.4.0
Date: Fri, 10 May 2024 06:59:41 +0000
Message-ID: <310439.r2049394642@nixpkgs.nixlore.dev>
In-Reply-To: <310439@nixpkgs.nixlore.dev>
References: <310439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310439#pullrequestreview-2049394642
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffs look good but commits still could use a minor adjustment as there are changes to tidalapi in the mpegdash commit.

example git commands
the commands below create `test-branch` from `fix-tidal` and then switches to the `test-branch` and performs some git transformations to undo the last three commits without modifying the files. then re-adding and committing the files. you can verify that this does what you want and then switch to the `fix-tidal` branch, perform the same commands but skip  `git switch -c test-branch fix-tidal`, and then force-push the change.
```console
git switch -c test-branch fix-tidal
git reset HEAD~3
git add pkgs/development/python-modules/mpegdash/ pkgs/top-level/python-packages.nix
git commit -m "python31{1,2}Packages.mpegdash: init at 0.4.0"
git commit -m "python31{1,2}Packages.tidalapi: fix build failure" pkgs/development/python-modules/tidalapi/default.nix

```
