From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 15 Jun 2024 09:45:29 +0000
Message-ID: <311198.c2169249733@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2169249733
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro
Before we continue this PR, could you please run `git rebase --interactive HEAD~8` and squash the related commits together? *(8 is the number of commits we're working with)*


```gitrebase
pick 8249698c6459 python3Packages.berkeleydb: init at 18.1.8
fixup 75fd18b275d1 python3Packages.berkeleydb: nixformat
pick a3b54f874865 exaile: replace bsddb3 by berkeleydb
pick eae86203b227 gramps: remove bsddb3, replace by berkeleydb
fixup 60192f6a43b9 python3Packages.gramps: remove unused import
drop 2304365f89e3 gramps: better format for imports
pick 1d5c4f87e413 python3Packages.bsddb3: fix test failure for Python 3.12+
fixup d8fedfbcf056 python3Packages.bsddb3: mark disabled for Python 3.10+
```

(Notice the first words are changed from `pick` to `fixup` in some cases. In those cases the changes of the commit marked as `fixup` will be squashed together with the commit above)
(I also marked the `gramps` formatting commit as `drop`, since it's not needed)

I also recommend changing `pick` to `reword` so that you can change the commit messages for the squashed commits, if you want to.
