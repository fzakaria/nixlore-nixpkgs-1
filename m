From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Sat, 16 Mar 2024 09:37:48 +0000
Message-ID: <295847.rc1527142427@nixpkgs.nixlore.dev>
In-Reply-To: <295847.rc1525380803@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev> <295847.rc1525380803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#discussion_r1527142427
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_html.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_html.py
> @@ -167,7 +167,7 @@ def test_full() -> None:
>            man(1)
>           </a> reference
> 
> -        <a id="b" />some <a id="a" />nested anchors
> +        <a id="b"></a>some <a id="a"></a>nested anchors

ok, so you stumbled into bug-compatibility with the docbook toolchain that has since been removed. `[]{...}` is inline *span* syntax in general and, as you noticed, should be turning into `span` tags instead of `a` tags. docbook-xsl did not do this so nrd does not do this either, but if you look further you'll notice that there *are* instances where this syntax is used to produce spans! just grep the nixos manual for `.keycap`.

if you're changing this bit, please change it to use span tags. it's much better that way, not just because the way nrd emit `a` tags for legacy reasons is not even entirely valid in modern html.
