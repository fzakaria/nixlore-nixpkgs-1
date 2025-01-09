From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docs: fix typo
Date: Thu, 09 Jan 2025 15:03:06 +0000
Message-ID: <372394.rc1908972388@nixpkgs.nixlore.dev>
In-Reply-To: <372394.rc1908952993@nixpkgs.nixlore.dev>
References: <372394@nixpkgs.nixlore.dev> <372394.rc1908952993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372394#discussion_r1908972388
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
> @@ -726,7 +726,7 @@ def tty_matches(last: bool) -> bool:
>              retry(tty_matches, timeout)
>  
>      def send_chars(self, chars: str, delay: float | None = 0.01) -> None:
> -        """
> +        r"""

Backticks might preserve literal characters in the language the docs are written in, but they don't in python code. Diffing the docs before and after my commit show that this change _does_ affect the docs.
```
$ diff before/share/doc/nixos/index.html after/share/doc/nixos/index.html
9c9
< <script src="./highlightjs/highlight.pack.js" type="text/javascript"></script><script src="./highlightjs/loader.js" type="text/javascript"></script><script src="./anchor.min.js" type="text/javascript"></script><script src="./anchor-use.js" type="text/javascript"></script><script src="/nix/store/jbb6003fi70xmszwrfk3r70sdjcmaji5-nixos-manual-html/share/doc/nixos/index-redirects.js" type="text/javascript"></script>
---
> <script src="./highlightjs/highlight.pack.js" type="text/javascript"></script><script src="./highlightjs/loader.js" type="text/javascript"></script><script src="./anchor.min.js" type="text/javascript"></script><script src="./anchor-use.js" type="text/javascript"></script><script src="/nix/store/dg0pkw0y31cdhjyz7xd4ii719zh450pj-nixos-manual-html/share/doc/nixos/index-redirects.js" type="text/javascript"></script>
9203c9203
< e.g., <code class="literal">send_chars(&quot;foobar   &quot;)</code> will type the string <code class="literal">foobar</code>
---
> e.g., <code class="literal">send_chars(&quot;foobar\n&quot;)</code> will type the string <code class="literal">foobar</code>
```
