From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Thu, 20 Mar 2025 11:45:44 +0000
Message-ID: <389086.rc2005441863@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995306200@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995306200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2005441863
X-GitHub-Login: GaetanLepage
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

Sorry, yes! You should put `lib.licenses...` and `with lib.maintainers`.
The top-level `with` pattern is discouraged.
Hope it's a bit clearer now :)
