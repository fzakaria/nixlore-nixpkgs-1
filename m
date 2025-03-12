From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Wed, 12 Mar 2025 02:07:55 +0000
Message-ID: <351056.rc1990420035@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978509801@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978509801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1990420035
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json b/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json

Well,`update-package-sets` can't be converted to other language, because it is just an interface to `./emacs2nix.nix`.

On the other hand, `update-from-overlay` can be converted, since it merely downloads the files from emacs-overlay.

I am inclined to play with Python!

- `urllib`to download the files
- `argparse` in case we need fine grained control (only download, only test, only melpa etc.)
-  [PyGithub](https://pygithub.readthedocs.io/en/stable/examples/Repository.html) to deal with Github API (convert master (or any tag whatsoever) to commit ID, etc).
