From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 01:04:00 +0000
Message-ID: <330595.c2334979991@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2334979991
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MELPA, like GNU ELPA, also follows "the package.el protocol", which means MELPA provides a [archive-contents] file and "built" package tarballs.  As a result, packages in MELPA can be generated in the same way as GNU ELPA.  I just tried `elpa2nix https://melpa.org/packages/ --names ./names.nix -o /tmp/melpa-as-elpa-generated.nix` and it works!  (Well, the generated homepage link is wrong, but that's not a big issue.)

However, currently, we do not treat MELPA the same as GNU ELPA when generating packages.  This is confusing to me. Maybe I missed something.  As the author of package generation for GNU ELPA @ttuegel and MELPA @bendlas, could you provide some context?

[archive-contents]: https://melpa.org/packages/archive-contents
