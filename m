From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Fri, 21 Mar 2025 10:37:12 +0000
Message-ID: <389086.rc2007304768@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995306200@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995306200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2007304768
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # depends on yet-unpackaged mkdocs-multirepo-plugin
> +    "tests/compatibility/test_multirepo.py"
> +    # depends on yet-unpackaged mkdocs-static-i18n plugin
> +    "tests/compatibility/test_static_i18n_folder.py"
> +    "tests/compatibility/test_static_i18n_suffix.py"
> +  ];
> +
> +  meta = with lib; {

Thank you for the answer. I am aware that top-level with is discouraged, but this is inside a `buildPythonPackage` call, not at the top-level. So I'd appreciate if we could distinguish more clearly between feedback backed by policy and subjective aesthetics. 
I see this as an instance of the later and would therefore take the liberty as the sole maintainer to leave this as-is, hope that's okay with you

If it was an issue, we would probably need a tree-wide change. At time of writting `rg 'meta = with lib;'|wc -l` yields 21299 instances in nixpkgs master.
