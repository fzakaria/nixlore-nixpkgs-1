From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Sun, 15 Sep 2024 17:34:28 +0000
Message-ID: <341302.rc1760173682@nixpkgs.nixlore.dev>
In-Reply-To: <341302.rc1756874999@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev> <341302.rc1756874999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#discussion_r1760173682
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  withWallet ? true,
> +  withZmq ? true,
> +  zeromq,
> +  util-linux ? null,
> +  Cocoa ? null,
> +}:
> +
> +stdenv.mkDerivation rec {

> i didnt really write that rec part, and i do personally try to avoid it
> if you look at each commit seperately, youll see the first one is a revert of somebody deleting dogecoin entirel

You could argue that `rec` is not worse than `finalAttrs` (which [I might say](https://github.com/NixOS/nixpkgs/issues/310373)). But your reason does not seem valid to me. "It is written by someone else" or "it used to be in nixpkgs" does not imply it meets the current practice. Legacy means legacy for a reason.

This should be reviewed as a new-package PR, because it adds a package which did not exist. You could reference the previous commit, but now that code is under your contribution and you are responsible for it.

But anyway, I think `rec` or `finalAttrs` are both acceptable for this PR.
