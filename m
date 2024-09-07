From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 12:58:26 +0000
Message-ID: <330595.c2335179341@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2335179341
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found https://github.com/nix-community/emacs2nix/issues/5#issuecomment-170408032

I guess dealing with recipes and building valid package tarballs for MELPA packages is better for reproducible builds assuming MELPA also not keeps old tarballs.

However, assuming cache.nixos.org keeps all FODs, then it is not a reproducibility issue for packages in Nixpkgs.  Only third party projects re-using package generation infra of Nixpkgs, such as emacs-overlay, have this reproducibility issue.  To reproduce, apply an old emacs-overlay and build a GNU-devel ELPA package.  If you are "lucky" enough, you will get a 404 for the tarball.

It is still a question whether it is worth adding complexity of package generation infra to get better reproducibility (only for third party projects).
