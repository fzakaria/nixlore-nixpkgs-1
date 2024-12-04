From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Wed, 04 Dec 2024 20:18:02 +0000
Message-ID: <281573.c2518476871@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-2518476871
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exceptional "components" that are always valid: `tree-wide:`

Note that `treewide:` is substantially more common; `git log --grep` produces 2043 commits containing the unhyphenated form, and only 87 commits containing the hyphenated form.

> Ability to name multiple components using commas (`pkg1, pkg2: fix foo`)

`git log --grep '{'` indicates that there is (also?) an existing pattern (~5564 commits, though that's definitely an overestimate) whereby [brace expansion syntax](https://www.gnu.org/software/bash/manual/html_node/Brace-Expansion.html) is imitated when making commits relating to multiple components, e.g. 86b5f88a2f39 ("{gcc8{,Stdenv},gfortran8}: drop"), debd6458f7cc ("{ponyc,pony-corral}: add numinit as maintainer"), d366b9a6f3b1 ("osu-lazer{,-bin}: add Guanran928 as maintainer").

I'd be wary of hard-enforcing much beyond "the first line matches `^.*\S: \S.*$` and the second line (if present) is blank" at least initially.
