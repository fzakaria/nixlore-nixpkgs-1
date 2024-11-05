From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 11:20:26 +0000
Message-ID: <353513.rc1829181598@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1829181598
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

Implicitly adding the current identifier as the anchor to the current location may be a design flaw after all. This situation should just not happen, but will intuitively happen if all one does when moving `foo` from `bar.html#foo` to `foo.html#foo` is prepending a new location. The first element of the redirects list should have been `bar.html#foo` to begin with, otherwise
- you have to modify two lines
- you'll almost certainly forget to do it manually
- there's no good way for the tool to check that you did (we can't meaningfully compare to the previous state of the repo)
