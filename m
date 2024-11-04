From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 09:10:32 +0000
Message-ID: <353513.rc1827407150@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827407150
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py
> @@ -0,0 +1,184 @@
> [...]
> +            "const redirects = REDIRECTS_PLACEHOLDER;",
> +        )
> +
> +        self.assertEqual(redirects.get_client_redirects("index.html"), "const redirects = {};")
> +
> +        result = redirects.get_client_redirects("foo.html")
> +        expected_redirects = {'some-section': 'foo.html#foo'}
> +        expected_script = f"const redirects = {json.dumps(expected_redirects)};"

```suggestion
        expected_script = f"const redirects = {json.dumps(expected_redirects)};"
        self.assertEqual(result, expected_script)
```
