From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2: disable test_elif_deep on s390x
Date: Mon, 09 Dec 2024 12:12:17 +0000
Message-ID: <346393.rc1875876294@nixpkgs.nixlore.dev>
In-Reply-To: <346393.patch.50dd8679d706@nixpkgs.nixlore.dev>
References: <346393@nixpkgs.nixlore.dev> <346393.patch.50dd8679d706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346393#discussion_r1875876294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -45,13 +45,15 @@ buildPythonPackage rec {
> [...]
> +    lib.optionals (pythonAtLeast "3.13") [
> +      # https://github.com/pallets/jinja/issues/1900
> +      "test_custom_async_iteratable_filter"
> +      "test_first"
> +      "test_loop_errors"
> +      "test_package_zip_list"
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isS390x [ "test_elif_deep" ];

We must add a comment here why that is disabled otherwise we easily will forget it.
