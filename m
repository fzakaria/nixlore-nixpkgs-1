From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 17:02:10 +0000
Message-ID: <353513.rc1828071982@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1827427308@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1827427308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1828071982
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_redirects.py
> @@ -0,0 +1,184 @@
> [...]
> +                'bar': ['index.html'],
> +            },
> +            "const redirects = REDIRECTS_PLACEHOLDER;",
> +        )
> +
> +        result = redirects.get_client_redirects("index.html")
> +        expected_redirects = {'some-section': 'index.html#foo', 'another-section': 'index.html#foo'}
> +        expected_script = f"const redirects = {json.dumps(expected_redirects)};"

Why not? Why should the redirects be a data structure *baked into a string* instead of the actual data structure, at any point except where you absolutely need a string? The string should be the final representation that we don't touch any more, IMO. And with the test we have a case where we touch it.
