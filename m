From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 04 Dec 2024 22:40:58 +0000
Message-ID: <330457.rc1870376186@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1826882716@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1826882716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1870376186
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -87,6 +92,16 @@ stdenvNoCC.mkDerivation {
> [...]
> +  NIX_PREFETCH_GIT_CHECKOUT_HOOK = if verifyTag then ''
> +    case "$rev" in
> +      refs/tags/*)
> +        clean_git -C "$dir" fetch origin "$rev:$rev";;
> +      *)
> +        clean_git -C "$dir" fetch origin "refs/tags/$rev:refs/tags/$rev";;
> +    esac
> +    '' else null;

TBH, a `tag` attribute would be fairly easy to add, and could also serve as a prelude for addressing `fetchGit`'s [limitations] in non-tag cases.

In short, when `rev` is a commit hash, the git protocol doesn't support fetching it directly from the remote, so `fetchGit` makes a shallow clone with a fixed depth and (currently) errors-out if the desired commit is only found at greater depths.

[limitations]: https://github.com/NixOS/nixpkgs/blob/9908000d505c5ef87bfc4940e7b2e62154a74dd8/pkgs/build-support/fetchgit/default.nix#L34-L54
