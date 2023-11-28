From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.66 -> 23.10.1
Date: Tue, 28 Nov 2023 20:57:55 +0000
Message-ID: <264796.rc1408412289@nixpkgs.nixlore.dev>
In-Reply-To: <264796.rc1407584151@nixpkgs.nixlore.dev>
References: <264796@nixpkgs.nixlore.dev> <264796.rc1407584151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264796#discussion_r1408412289
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/patches/skip-formatting-python-code.patch b/pkgs/games/anki/patches/skip-formatting-python-code.patch
> @@ -1,31 +1,21 @@
> -From 104572dc7ebb75061b867158ce3d4311d8cf4594 Mon Sep 17 00:00:00 2001
> -From: Euan Kemp <euank@euank.com>

I personally prefer full patches (the workflow I used on my end of the update was: checkout anki 2.1.66, apply all 3 patches, git rebase to latest, resolve conflicts, `git format-patch HEAD^^^` to recreate the three commits -- so for the first step of applying the patches locally having full patch headers with a commit message/author allows using `git am` which is appreciable)
Using git rebase that way keeps the author that was in the patch, which doesn't change just because there were conflicts -- I think this makes most sense as the hard part is the idea of what to change, not the nitty gritty. (In theory if you want to claim your work on the patch you'd add `Co-authored-by` in the commit message body instead - you're correct in that we also have similar information in the nixpkgs git history but adding the patch doesn't mean you wrote it, many of the patches there have actually been written by someone else for the other project and just committed there, so I would only look there if the patch contains no author information)

Anyway, @euank himself didn't point it out so probably doesn't mind, and it's not that much extra work to apply the diffs manually if I ever need to work on this again so I have no strong feeling either way; let's keep plain diffs as you changed. Sorry for taking your time :)
