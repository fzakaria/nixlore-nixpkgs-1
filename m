From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Fri, 02 Aug 2024 07:21:43 +0000
Message-ID: <313497.c2264737459@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2264737459
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I said untracked _files_ not unstaged changes.

Flake-based nix in a git repo (i.e. `git+<whatever>://` urls) will only see paths that are part of the git index. However, if you use `path:` urls, nix will see whatever the filesystem sees - in fact it will even copy the `.git` folder (and of course `.gitignore`d files) to the store.

When you don't explicitly specify a protocol, but provide a path, nix on the CLI and when reading flake inputs will try to intelligently guess whether it's a git-type flake or not. On the other hand, `getFlake` (as I just rediscovered) will not, and just assumes it's `path:`; to override that behaviour requires using `git+file://` explicitly.

That discrepancy in behaviour will lead to different evaluation if you were to use, say, `nixos-rebuild` vs this `nixos-option`, by default. Unless we avoid using `getFlake` or use the workaround above of trying to "intelligently" determine the protocol ourselves, or the end user knows and puts `git+file://` explicitly.
