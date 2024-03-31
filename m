From: "higherorderfunctor" <higherorderfunctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_standardnotes_3.181.23_=E2=86=92_3.191.4?=
Date: Sun, 31 Mar 2024 22:53:43 +0000
Message-ID: <293270.c2028938362@nixpkgs.nixlore.dev>
In-Reply-To: <293270@nixpkgs.nixlore.dev>
References: <293270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293270#issuecomment-2028938362
X-GitHub-Login: higherorderfunctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overlay works for me.  Just overriding the `version` and `src` [breaks](https://discourse.nixos.org/t/standardnotes-3-191-4-fails-to-build/40934) without the phase changes due to the spaces in the path during `updateAutotoolsGnuConfigScriptsPhase`.  It appears to split the path here: https://github.com/NixOS/nixpkgs/blob/0f0e60bdd4a31a6ae291943e145a3cc60ffa77cc/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh#L7

Also need to pin `electron_27` to match the package version set here: https://github.com/standardnotes/app/blob/4b19076f9b549a00c98eca8e1c35ee0d62e05155/packages/desktop/package.json#L46

Edit: my current overlay for standard notes tracking upstream repo using nvfetcher: https://github.com/higherorderfunctor/nixos-config/blob/dotfiles/overlays/standardnotes-overlay.nix
