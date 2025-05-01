From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Thu, 01 May 2025 17:16:06 +0000
Message-ID: <403166.rc2070543107@nixpkgs.nixlore.dev>
In-Reply-To: <403166.rc2070494237@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.rc2070494237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2070543107
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    pytestCheckHook
> +    datamodel-code-generator
> +    litellm
> +    pillow
> +  ] ++ litellm.optional-dependencies.proxy;
> +
> +  # Don't try to write to default cache dir (~/.dspy_cache) during import check
> +  DSPY_CACHEDIR = "$(TMPDIR)/dummy";

Fixed.
