From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 09:05:34 +0000
Message-ID: <353513.rc1827401342@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827401342
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py
> @@ -0,0 +1,184 @@
> [...]
> +        after = self.setup_boilerplate(
> +            sources={"foo.md": "# Foo Prime {#foo-prime}\n## Bar {#bar}"},
> +            redirects={"foo-prime": ["foo.html", "foo.html#foo"], "bar": ["foo.html"]},
> +        )
> +        after.raise_errors()
> +
> +    def test_leaf_identifier_moved_to_different_file(self):
> +        """Test moving a leaf identifier to a different source file."""

```suggestion
        """Test moving a leaf identifier to a different output file."""
```

This is done implicitly through how the boilerplate is set up, so it's not enough to say it's just moving to a different source file.
