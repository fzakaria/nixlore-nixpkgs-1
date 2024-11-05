From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 11:25:26 +0000
Message-ID: <353513.rc1829187735@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1829170605@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1829170605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1829187735
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py
> @@ -0,0 +1,228 @@
> [...]
> +
> +    def test_client_path_with_server_redirect(self):
> +        """Test for client paths with server redirects."""
> +        md = self.setup_test(
> +            sources={"foo.md": "# Foo {#foo}"},
> +            raw_redirects={"foo": ["foo.html", "bar.html", "bar.html#foo"]}
> +        )
> +        self.assert_redirect_error({"client_paths_with_server_redirects": ["bar.html#foo"]}, md)

Unsure, but I remember the unit test logs showing a list, not a dict -- again, not sure how that's possible; but I'll fix the types.
