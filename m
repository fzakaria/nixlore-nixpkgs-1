From: "StarLederer" <StarLederer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCodium (with extensions) is unable to install extensions onto remotes due to missing `.config` directory
Date: Wed, 17 Jan 2024 10:11:34 +0000
Message-ID: <275669.c1895493164@nixpkgs.nixlore.dev>
In-Reply-To: <275669@nixpkgs.nixlore.dev>
References: <275669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275669#issuecomment-1895493164
X-GitHub-Login: StarLederer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried packaging a patched extension back to `.vsix` so it can be placed in `.config` but realized that this is, first of all, not a solution, and second, it is not even guaranteed (or likely) to work.

Packaging a nix-patched extension back to `.vsix` usually makes it only work on Nix remotes but we cannot assume what the remote is like, it can very well be an FHS system. Admittedly, we are not making the problem worse either because the original solution developed by VSCdoe contributors makes the same assumption about FHS but shifting the problem around is not goiong to help anyone.

On top of that, serving a Nix-patched extension is not actually going to work because patching is usually system-specific and what was patched for the host system is not at all guaranteed to work on the remote because their Nix stores most likely do not match.

It looks like this problem is rooted very deeply in VSCode.
