From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: after `require`ing the package in which they are defined, functions are incorrectly flagged as `subr`s as according to `subrp`
Date: Sun, 21 Apr 2024 05:12:44 +0000
Message-ID: <305635.c2067907265@nixpkgs.nixlore.dev>
In-Reply-To: <305635@nixpkgs.nixlore.dev>
References: <305635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305635#issuecomment-2067907265
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference might be native-comp (`subr-native-elisp-p` returns `t` for `browse-url-at-point` for me).

> This causes downstream issues like the built-in `apropos-documentation` failing to find documentation for the function.

I think that fits with native-comp being the issue. `(apropos-safe-documentation 'browse-url-at-point)` returns `nil`, while `(documentation 'browse-url-at-point)` works. The latter has [code](https://git.savannah.gnu.org/cgit/emacs.git/tree/src/doc.c?h=emacs-29.3#n333) to handle natively-compiled functions, and at first glance I don't see the equivalent in [the former](https://git.savannah.gnu.org/cgit/emacs.git/tree/lisp/apropos.el?h=emacs-29.3#n1141).

(That code has changed substantially at head, so it might already be fixed upstream...)
