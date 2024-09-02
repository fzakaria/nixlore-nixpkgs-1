From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Mon, 02 Sep 2024 17:35:43 +0000
Message-ID: <338010.rc1741148489@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1739644300@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1739644300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1741148489
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +in
> +melpaBuild {
> +  pname = "cask";
> +  inherit version;
>  
>    src = fetchFromGitHub {
> +    pname = "cask-source";
> +    inherit version;

As a package developer, sometimes I test various more or less unrelated things at the same time.
It is easier than creating a lot of dedicated branches and swapping among them.
Further, `nixpkgs-review` makes it easier to test various modifications at the same time.
(Obviously, since GitHub forces a merge-branch style of development, I split the modifications into dedicated branches before uploading them.)

Supposing nothing else goes wrong and I am dealing with only one fetcher, naming the fetcher is redundant indeed.

On the other hand, as a regular user I have bumped around hash mismatches when `nixos-rebuild` ing my local machine.
Not a serious problem, for sure - I just waited one day to try again.

Nonetheless the message is cryptic. By adding `name` it becomes a bit less cryptic.

Since it is common practice to add workarounds for many things too hard to fix in Nixpkgs, I feel justified in using this.
It is way easier to understand and accept when compared to (say) `wafHook = waf.hook;`...
