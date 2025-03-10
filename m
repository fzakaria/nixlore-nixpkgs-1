From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emmet-language-server: 2.6.0 -> 2.6.1, repackage using pnpm.fetchDeps
Date: Mon, 10 Mar 2025 21:58:02 +0000
Message-ID: <373745.c2711939356@nixpkgs.nixlore.dev>
In-Reply-To: <373745@nixpkgs.nixlore.dev>
References: <373745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373745#issuecomment-2711939356
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails due to broken symlinks
```
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/.bin/nypm: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/.bin/giget: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.bin/bumpp: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
/nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.bin/installServerIntoExtension: interpreter directive changed from "#!/bin/sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
rewriting symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/bin/emmet-language-server to be relative to /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/undici-types points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/undici-types@6.19.8/node_modules/undici-types
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/ignore-by-default points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/ignore-by-default@1.0.1/node_modules/ignore-by-default
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/minimatch points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/minimatch@3.1.2/node_modules/minimatch
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/pstree.remy points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/pstree.remy@1.1.8/node_modules/pstree.remy
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/simple-update-notifier points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/simple-update-notifier@2.0.0/node_modules/simple-update-notifier
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/supports-color points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/supports-color@5.5.0/node_modules/supports-color
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/touch points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/touch@3.1.0/node_modules/touch
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/undefsafe points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/undefsafe@2.0.5/node_modules/undefsafe
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/ms points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/ms@2.1.3/node_modules/ms
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/has-flag points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/has-flag@3.0.0/node_modules/has-flag
ERROR: noBrokenSymlinks: the symlink /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/node_modules/nopt points to a missing target: /nix/store/p96xyfnbd0pwi7w7xfqg32yrvk5dhq4p-emmet-language-server-2.6.1/lib/emmet-language-server/node_modules/.pnpm/nopt@1.0.10/node_modules/nopt
ERROR: noBrokenSymlinks: found 11 dangling symlinks and 0 reflexive symlinks
```
