From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 11:25:31 +0000
Message-ID: <353513.rc1829187848@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1829181598@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1829181598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1829187848
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py
> @@ -0,0 +1,228 @@
> [...]
> +        )
> +        self.assert_redirect_error({"divergent_redirects": ["old-foo.html"]}, md)
> +
> +    def test_client_path_with_server_redirect(self):
> +        """Test for client paths with server redirects."""
> +        md = self.setup_test(
> +            sources={"foo.md": "# Foo {#foo}"},
> +            raw_redirects={"foo": ["foo.html", "bar.html", "bar.html#foo"]}

Also I don't think that with the redirects checks enabled, we'll ever have a situation where a file will move as a whole merely by moving identifiers. Even top-level headings will require creating such an element-wise entry.

The only way moving a whole file can happen is by changing `html:into-file` directives. We should definitely catch that too, eventually, but not in this PR. It's also generally a more tricky situation: Say, we move rename `bar.html` to `foo.html`, then all anchor redirects for `bar.html` must move to `foo.html.` Prepending an entry to every identifier redirects list will work, but only run client-side. What we'd want in that situation is a new server-side redirect `bar.html -> foo.html` and that requires rewriting all `bar.html` entries in the redirects database to `foo.html` because otherwise those redirects just won't apply for the new output file.

We *could* catch such a situation programmatically, in the special case where the elements in the new location are a superset of the elements in the old location.
