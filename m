From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 14:39:54 +0000
Message-ID: <376129.rc1938507163@nixpkgs.nixlore.dev>
In-Reply-To: <376129.rc1938506528@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.rc1938506528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938507163
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    "tests/"
> +
> +    # -- tests/tools/test_module_summary.py --
> +    # models.alexnet(pretrained=True) -> PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
> +    #
> +    # Working around this with `preBuild = "export HOME=$(mktemp -d)";` would not help either,
> +    # as the tests then reach out to `download.pytorch.org`, which will never work.
> +    "--deselect=tests/tools/test_module_summary.py::ModuleSummaryTest::test_alexnet_print"

IIRC `disabledTests` matches only the function name, so I ended up disabling more tests than I wanted to (there is also an identically named function outside of ModuleSummaryTest elsewhere), so I tried to be as selective as I could.
