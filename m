From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-xlatex: fix xwidgets dependency
Date: Mon, 04 Nov 2024 22:34:05 +0000
Message-ID: <353716.r2414267172@nixpkgs.nixlore.dev>
In-Reply-To: <353716@nixpkgs.nixlore.dev>
References: <353716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353716#pullrequestreview-2414267172
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for you contribution!

---

Like Haskell and Python, each Emacs favor has its own Emacs lisp package set which can be accessed by the `.pkgs` attrubute.  For example, the Emacs package set for `pkgs.emacs` is `pkgs.emacs.pkgs` and the Emacs package set for `pkgs.emacs-nox` is `pkgs.emacs-nox.pkgs`.

Each package set is built bythe corresponding Emacs favor.  For example, packages in `pkgs.emacs-nox.pkgs` are all built by `pkgs.emacs-nox`.

Currently, only one specific Emacs lisp package set is built on hydra, that is `pkgs.emacs.pkgs`.  `pkgs.emacs` does not enable Xwidgets, so `org-xlatex` fails.  This failure is intended and should not be "fixed".

---

One possible improvement is to automatically mark those affected packages as broken.  It is easy to do.  I have not done it because currently it is not a big issue because only `org-xlatex` is affected.
