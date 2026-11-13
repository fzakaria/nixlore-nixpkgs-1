From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazylibrarian: init at 0-unstable-2025-07-08
Date: Fri, 13 Nov 2026 16:26:32 +0000
Message-ID: <423722.rc4565875934@nixpkgs.nixlore.dev>
In-Reply-To: <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev> <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722#discussion_r4565875934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazylibrarian/package.nix b/pkgs/by-name/la/lazylibrarian/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    runHook preCheck
> +    # Both need network: test_icrawler crawls live image search engines (and
> +    # hangs without it), the deselected test looks an author up unmocked.
> +    HOME=$(mktemp -d) ${testEnv.interpreter} -m pytest -p no:cacheprovider unittests \
> +      --ignore=unittests/test_icrawler.py \
> +      --deselect=unittests/test_importer.py::ImporterTest::test_add_author_name_to_db_UnknownPerson
> +    runHook postCheck
> +  '';

We really cannot use pytestCheckHook?
