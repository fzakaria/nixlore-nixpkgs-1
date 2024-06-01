From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 06:58:52 +0000
Message-ID: <316230.c2143331620@nixpkgs.nixlore.dev>
In-Reply-To: <316230@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#issuecomment-2143331620
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird workaround imho.

Not so weird actually.  The first thing of many Emacs users after their system boots is to open an Emacs frame.  I am one of them.  That's the reason why I cannot reproduce your TUI issue initially.  Only after some thoughs, I find it requires no existence of GUI frames.

> if a user desires to use emacs strictly in the terminal, they better set emacs.package = pkgs.emacs-nox

One disadvantage is that cache is not provided for `pkgs.emacs-nox.pkgs` by cache.nixos.org.  So even if a user only use TUI Emacs, he may still choose `pkgs.emacs`.

> My proposal is to add an option to set flags passed to `emacsclient`.

Does this proposal satisfy you?

You never know how a Emacs user uses Emacs.
