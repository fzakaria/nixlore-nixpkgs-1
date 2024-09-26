From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: do not allow webkitgtk for now
Date: Thu, 26 Sep 2024 13:24:44 +0000
Message-ID: <344631.c2376968995@nixpkgs.nixlore.dev>
In-Reply-To: <344631@nixpkgs.nixlore.dev>
References: <344631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344631#issuecomment-2376968995
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any event, while you're right that the build is currently unaffected on Emacs 30.0.91, the behavior that motivated the upstream report in the first place (Emacs aborting after `M-x xwidget-webkit-browse-url`) [still manifests in Emacs 30.x](https://lists.gnu.org/archive/html/bug-gnu-emacs/2023-09/msg01905.html).

Makes sense.

> I think it still makes sense to have some sort of patch here in `nixpkgs`, possibly adding in some older version of `webkitgtk` compatible with an xwidgets-enhanced Emacs instead of disabling xwidgets.

I think it is better to just disable `withXwidgets` if Emacs is new enough.

```nix
withXwidgets ? lib.versionOlder version "30"
```
