From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 09:26:33 +0000
Message-ID: <353513.rc1827427308@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827427308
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

Either `sort_keys=True` or read back the JSON into a dict. Or even better: let `get_client_redirects()` return a dict, and serialize that to JSON at the call site.
