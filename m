From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: refactor
Date: Sun, 30 Mar 2025 09:16:50 +0000
Message-ID: <394539.rc2020106019@nixpkgs.nixlore.dev>
In-Reply-To: <394539.patch.57b892386507@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev> <394539.patch.57b892386507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539#discussion_r2020106019
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -144,7 +144,7 @@ rec {
>      (mkDerivationSuper args).overrideAttrs (prevAttrs:
>        if prevAttrs ? env.NIX_CFLAGS_LINK then {
>          env = prevAttrs.env // {
> -          NIX_CFLAGS_LINK = toString args.env.NIX_CFLAGS_LINK
> +          NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "")

Why is this commit in this PR? If it's fixing an issue introduced by a commit in this PR, it should be either squashed into that commit, or ordered before it, so we never have a broken middle state.
