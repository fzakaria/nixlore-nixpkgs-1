From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.python-hglib: Remove nose dependency; modernize
Date: Mon, 29 Jul 2024 10:41:05 +0000
Message-ID: <330739.rc1694996801@nixpkgs.nixlore.dev>
In-Reply-To: <330739.patch.ea02102a7c0f@nixpkgs.nixlore.dev>
References: <330739@nixpkgs.nixlore.dev> <330739.patch.ea02102a7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330739#discussion_r1694996801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -8,43 +8,39 @@
> [...]
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "pytest-runner" "" \
> -      --replace "MarkupSafe>=1.1.1,<=2.0.1" "MarkupSafe>=1.1.1"
> +      --replace-fail "pytest-runner" ""
>    '';

Can you use `pythonRemoveDeps` for this?
