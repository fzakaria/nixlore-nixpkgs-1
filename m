From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sat, 19 Apr 2025 15:08:46 +0000
Message-ID: <397604.r2779994961@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#pullrequestreview-2779994961
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change goes in the wrong direction: see my previous comment here https://github.com/NixOS/nixpkgs/pull/255208#pullrequestreview-1630054255

It is unreasonable to expect `makeBinaryWrapper` to be a drop-in replacement for `makeShellWrapper`, because shell wrappers can use shell features at runtime, e.g. make use of variable expansion to use environment variables that are only defined at runtime, whereas a binary wrapper would have to essentially reimplement a shell to get this functionality, which I don't think is desirable.

The correct interface for a binary wrapper, which would also allow arguments with whitespace, is to have an `--add-flag` (and corresponding `--append-flag`) flag that adds a *single* *verbatim* flag to the wrapper's command line. One can then do things like `makeBinaryWrapper --add-flag --cmd --add-flag 'lua somestuff'`.

(Making this a new, separate flag seems more realistic than changing `--add-flags`'s behaviour, given how breaking of a change this is.)
