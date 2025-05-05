From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 05 May 2025 22:37:56 +0000
Message-ID: <386514.c2852513375@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2852513375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to mention that there were some revert fixup commits that needed to be dropped from the rebase todo.

I have pushed adjusted rebase 0c3b78bcd70218b33f531876ce63c5ad7e937236.

You can see the differences with:
```shell
meld <(git log --reverse -p dc8152a2145919b8f6c9c18e0c24ca68ddf45296..7b37883927f4921cb8088fa38216d8dbf359eb5d) <(git log --reverse -p dc8152a2145919b8f6c9c18e0c24ca68ddf45296..0c3b78bcd70218b33f531876ce63c5ad7e937236)
```
(reified from the following fish command:
```fish
meld (git log --reverse -p $(git merge-base upstream/master upstream/gnome)..upstream/gnome | psub) (git log --reverse -p $(git merge-base upstream/master HEAD)..HEAD | psub)
```
Add `^commit [0-9a-f]{40}` to Text Filters in Meld Preferences to reduce the noise.
