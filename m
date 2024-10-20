From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: adopt and rewrite (staging)
Date: Sun, 20 Oct 2024 22:33:37 +0000
Message-ID: <347958.rc1807958066@nixpkgs.nixlore.dev>
In-Reply-To: <347958.rc1797543376@nixpkgs.nixlore.dev>
References: <347958@nixpkgs.nixlore.dev> <347958.rc1797543376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347958#discussion_r1807958066
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -22,21 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    configureFlags = [
> -    # Look for 'sysless' in /etc.
> -    "--sysconfdir=/etc"
> -    "--with-regex=pcre2"
> -  ] ++ lib.optional withSecure "--with-secure";
> +    "--sysconfdir=/etc" # Look for 'sysless' in /etc
> +    (lib.withFeatureAs true "regex" "pcre2")
> +    (lib.withFeature withSecure "secure")

Looks like this PR breaks `pkgs.less`, but the real culprit is that:

* less's build system will compile with secure support if `--with-secure` is passed, or if `--without-secure` is passed (confusing!). This is what was observed in https://github.com/NixOS/nixpkgs/pull/311928/files#r1603176522
* `less` 661 broken secure support, now fixed in `less` 668: https://www.greenwoodsoftware.com/less/news.668.html .

On inspection, I noticed that less 668 fixes the `--without-secure` issue too: https://github.com/gwsw/less/issues/581

1. Upgrade to `less` 668. https://github.com/NixOS/nixpkgs/pull/350108
2. Submit this PR.
5. I add a package/test for secure mode.
6. (I resume work planning to enable secure mode by default.)
