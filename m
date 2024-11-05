From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 11:48:00 +0000
Message-ID: <353513.rc1829215057@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1829181598@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1829181598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1829215057
X-GitHub-Login: GetPsyched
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

> What we'd want in that situation is a new server-side redirect bar.html -> foo.html and that requires rewriting all bar.html entries in the redirects database to foo.html because otherwise those redirects just won't apply for the new output file.

That's precisely what I'm enforcing with this rule.

> We could catch such a situation programmatically, in the special case where the elements in the new location are a superset of the elements in the old location.

That's certainly possible, with little effort too I think. It should be as simple as modifying `get_client_redirects()` to check if its `redirection_target` exists as a destination path of some server-side redirect, and pull in all the client-side redirects that originate from its the source path.

Should we do it this way? It would lead to smaller diffs when server-side redirects ever happen. Not sure what are the cons of doing this.
