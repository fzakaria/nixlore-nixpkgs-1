From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 03:14:39 +0000
Message-ID: <330595.c2335018899@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2335018899
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For multi-file manualPackages, a build phase is needed to make a valid multi-file package tarball from their source repo.  melpaBuild has a build phase and elpaBuild does not.  This is the key difference between them.  What do you mean by "unifying them"?

How to actually do the build phase is another question.  Currently, we use MELPA's package-build package for that, so a recipe is needed.  If you roll your own build phase, you may not need a recipe but you still need a way to pass the related info, such as which files should be included in the package.  I would say a thing like recipe is necessary for a build phase, but it can be more nix-friendly.

---

BTW, this issue is about generating emacs packages. Discussions about elpaBuild and melpaBuild seem a bit offtopic.  Maybe they should be discussed in their own issue.
