From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Thu, 14 Mar 2024 23:40:26 +0000
Message-ID: <295847.rc1525603132@nixpkgs.nixlore.dev>
In-Reply-To: <295847.rc1525380803@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev> <295847.rc1525380803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#discussion_r1525603132
X-GitHub-Login: DanielSidhion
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

It is kinda weird because of some confusing design choices made by nixos-render-docs:

It supports the syntax `[]{#some-id-here}`, which can have text inside it (but doesn't make sense to, as you'll see shortly): `[some text]{#some-id-here}`.

This is different from the usual "link syntax": `[some text](#some-id-here)`.

The first syntax (the one with `{}`) **declares** an element with an `id`. This is used so we can jump to a specific point in the document by going to `https://nixos.org/manual/.../stable#id`.

The "link syntax" **adds** a link to the text inside: `[some text](#some-id-here)` becomes ` <#some-id-here>some text</a>`.

The confusing choice is that the other syntax *also* creates an `<a>` tag: `<a id=>`, but in this case, the `<a`> tag isn't used as a link  to anything. It is merely used as an element with an `id`. Note that the `<a>` doesn't have an `href` attribute. It is essentially useless. It could've been a `` or some other element.

Because of that, it doesn't make sense to have text inside the `[]{#some-id-here}` (and consequently inside the `<a id="..."></a>`), because we're not adding any links there. We're just marking that place in the text because we want to be able to jump to it by going to `https://nixos.org/...#some-id-here`.
