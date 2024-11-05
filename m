From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 11:12:20 +0000
Message-ID: <353513.rc1829170605@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1829170605
X-GitHub-Login: fricklerhandwerk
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

I wonder how this can pass, because [here](https://github.com/NixOS/nixpkgs/pull/353513/files#diff-9bdf5c28b6cdf553d0d4e6735b57327691c4ad1bb8306e036c2b213fc460abe8R176) we're assigning dict fields
