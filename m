From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 15:07:54 +0000
Message-ID: <357383.rc1850487996@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1850487996
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
> @@ -0,0 +1,52 @@
> [...]
> +    def test_add_content(self):
> +        initial_redirects = {}
> +        final_redirects = {"foo": ["path/to/foo.html#foo"]}
> +
> +        result = add_content(initial_redirects, "foo", "path/to/foo.html")
> +        self.assertEqual(result, final_redirects)
> +
> +        with self.assertRaises(SystemExit):

Not critical, but better to match against domain-specific exceptions (e.g. `IdentiferExists` and such)
