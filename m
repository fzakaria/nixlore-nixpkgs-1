From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:15:40 +0000
Message-ID: <357383.rc1860278828@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860278828
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
> @@ -0,0 +1,86 @@
> [...]
> +            "baz": ["path/to/baz.html#baz"],
> +        }
> +        final_redirects = {
> +            "bar": ["path/to/bar.html#bar", "new/path.html#foo", "path/to/foo.html#foo"],
> +            "baz": ["path/to/baz.html#baz"],
> +        }
> +
> +        result = remove_and_redirect(initial_redirects, "foo", "path/to/bar.html", "bar")

```suggestion
        result = remove_and_redirect(initial_redirects, "foo", "bar")
```

There's no need to specify the location of `bar`. The semantics should be "redirect to where `bar` lives".
