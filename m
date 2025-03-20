From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 10:20:12 +0000
Message-ID: <391407.c2739863769@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2739863769
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@opsroller

> This is a joke, right?

Please be kind and adhere to our [Code of Conduct][coc].

[coc]: https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md



> This is the correct way, https://neo4j.com/developer/kb/setting-max-open-file-limits-on-osx/

IIUC, this setting only affects `daemon`s, not `user agent`s.  So it has no effect if a user opens a GUI Emacs.



Quoting your [reverting PR](https://github.com/NixOS/nixpkgs/pull/391475#issue-2934070477)

> This should be handled via proper MacOS apis, not some inline hack.

What proper MacOS apis do you have in mind?  Please share it as it will help users having this "too many open files" issue.

> The changes merged introduce severe performance impacts when using emacs on battery.

What is the severe performance impacts?  How to reproduce it?  If the issue is reproducible, we should revert this PR.

What channel do you use?  I ask this because this PR has not yet reached any [channels] at the time of your writing.  This makes me wonder if the severe performance impact is caused by this PR.

> The FD_SETSIZE is a cheap way to fix the issues that few people have encountered when using Emacs + LSP, which points to the fact that the issue should be solved directly within the Emacs codebase and not NixPkgs.

I do not follow.  The issue is a low limit of open file number imposed by darwin.  Why should / How can it be fixed in Emacs codebase?

EDIT: Ah, maybe you mean make Emacs not use select on darwin.

> Another reason to not go the route of FD_SETSIZE https://threadreaderapp.com/thread/1723398619313603068.html

As I [said][1] before, I know nothing about darwin.  However, a quick search tells me that darwin select is different so your link may not apply.


[channels]: https://status.nixos.org/
[1]: https://github.com/nix-community/emacs-overlay/pull/480#pullrequestreview-2687638865
