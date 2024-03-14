From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Thu, 14 Mar 2024 19:18:49 +0000
Message-ID: <295847.rc1525380803@nixpkgs.nixlore.dev>
In-Reply-To: <295847.patch.42e34317cb0d@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev> <295847.patch.42e34317cb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#discussion_r1525380803
X-GitHub-Login: hsjobeki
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

I don't understand this test. Isn't this a nested anchor?
```html
<a>
   Anchor
   <a>
     Nested Anchor
   </a>
</a>
```
We only have consecutive empty anchors in front of regular paragraphs:
```html
<p>
<a></a>
Some text
<a></a>
Some more text
</p>
```
