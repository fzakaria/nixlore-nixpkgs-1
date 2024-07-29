From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Mon, 29 Jul 2024 05:54:09 +0000
Message-ID: <330595.c2255001508@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2255001508
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improving Nixpkgs Emacs infra is always on my TODO list, such as ~correcting the generated `meta.homepage`~, replacing `sha256` to `hash` and ~not adding `emacs` to `packageRequires`~.  So I am glad to see people working towards similar goals!

cc @AndersonTorres 

---

Reducing maintenance cost seems to be your main motivation.

You approach it by reducing dependencies.  However, maintainability is more then just reducing dependencies and reducing dependencies may not improve maintainability.  For example, promise is better than callback (used by `url-http`) and `sleep-for` is a code smell to me.  Abstraction is added for a reason.  That being said, unifying the update code for ELPA and MELPA in your work is good, I think.

About the inactivity of `emacs2nix`, maybe it is because it has [always][1] been working well.  So there is nothing need to be changed there.  I have not touched its codebase yet, so I am not sure about its extensibility.

Last but not least, the people who actually do the maintenance are also [important][2].   Currently, I am one of these people and I personally think Haskell (used by `emacs2nix`) is better than elisp for this not-very-trivial task.  And according to your words, you may not do maintenance.

[1]: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-487986860
[2]: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-489135037
