From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 13:27:05 +0000
Message-ID: <353513.rc1827731064@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1827427308@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1827427308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827731064
X-GitHub-Login: GetPsyched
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

My concern with having `get_client_redirects()` return a dict is that it moves the responsibility of handling the substitution to `_file_header()` and it isn't really its job to do that? Or am I wrong to think that
