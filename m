From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: do not allow webkitgtk for now
Date: Thu, 26 Sep 2024 13:13:40 +0000
Message-ID: <344631.c2376939539@nixpkgs.nixlore.dev>
In-Reply-To: <344631@nixpkgs.nixlore.dev>
References: <344631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344631#issuecomment-2376939539
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emacsens in Nixpkgs, including Emacs-30.0.91, are not affected. Users who override `src` to the latest source code should handle this on their own. IMHO, merging this PR into Nixpkgs causes rebuilds without much benefits. emacs-overlay is a good target for this change.

~You're right, I thought that change was merged into the `emacs-30` branch, but it doesn't seem to be there. [Eli Zaretskii seems to have intended for `emacs-30` to contain that change](https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg01115.html), so I'll ask him if the apparent absence of the change on the release branch was intentional or an accidental omission.~ I misread, the corresponding change actually does exist on the `emacs-30` branch; it's just not in 30.0.91. So I think accommodating the eventual 30.1 here in `nixpkgs` would be better than doing it in the overlay.

In any event, while you're right that the build is currently unaffected on Emacs 30.0.91, the behavior that motivated the upstream report in the first place (Emacs aborting after `M-x xwidget-webkit-browse-url`) [still manifests in Emacs 30.x](https://lists.gnu.org/archive/html/bug-gnu-emacs/2023-09/msg01905.html). So I think it still makes sense to have some sort of patch here in `nixpkgs`, possibly adding in some older version of `webkitgtk` compatible with an xwidgets-enhanced Emacs instead of disabling xwidgets.
