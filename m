From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 04 Dec 2024 17:38:49 +0000
Message-ID: <331006.rc1870007513@nixpkgs.nixlore.dev>
In-Reply-To: <331006.rc1706375817@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.rc1706375817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1870007513
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "mdformat-wikilink";
> +    rev = "v${version}";
> +    hash = "sha256-KOPh9iZfb3GCvslQeYBgqNaOyqtWi2llkaiWE7nmcJo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pytest-cov

@natsukium apologies for ignorance. Not seeing `substituteInPlace` nor `postPatch` being touched in the files I've modified. Is this occurring at some higher module?

EDIT: Ah I see the error is being triggered in the package source `pyproject.toml`.

EDIT2: I've moved `pytest-cov` to `nativeCheckInputs` as it's called by the package's `pyproject.toml`.
