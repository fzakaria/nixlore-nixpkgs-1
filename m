From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.10.0
Date: Mon, 09 Dec 2024 09:16:49 +0000
Message-ID: <357585.rc1875628693@nixpkgs.nixlore.dev>
In-Reply-To: <357585.rc1874579132@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev> <357585.rc1874579132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585#discussion_r1875628693
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    version = "0.79.1";
> +    src = fetchFromGitHub {
> +      owner = "Textualize";
> +      repo = "textual";
> +      rev = "v${version}";
> +      hash = "sha256-laGhjlsFWcSgDnTjLSJMdfM6BRZTezIzFSsyVUhpr3Q=";
> +    };
> +  };

However when I disable that test, upon building the tests fail. 
Tail of the failure log:
```
v^*'
            ) from e
E           AttributeError: 'module' object at textual.document._syntax_aware_document has no attribute 'get_language'

/nix/store/ziygfgrrfki93xcr567isy6j2431qp7i-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/monkeypatch.py:92: AttributeError
=========================== short test summary info ============================
FAILED tests/test_features.py::test_textual_env_var - AssertionError: assert None is not None
FAILED tests/text_area/test_languages.py::test_register_language - ModuleNotFoundError: No module named 'tree_sitter_languages'
FAILED tests/text_area/test_languages.py::test_register_language_existing_language - AssertionError: assert 0 > 0
FAILED tests/text_area/test_languages.py::test_language_binary_missing - AttributeError: 'module' object at textual.document._syntax_aware_document ...
============ 4 failed, 2624 passed, 1 skipped, 3 xfailed in 34.66s =============
```
