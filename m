From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Wed, 09 Oct 2024 20:12:20 +0000
Message-ID: <346397.rc1794167604@nixpkgs.nixlore.dev>
In-Reply-To: <346397.patch.ce2c071f8d65@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev> <346397.patch.ce2c071f8d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#discussion_r1794167604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -113,6 +114,7 @@ buildPythonPackage rec {
>        # don't run benchmarks
>        "test_import_time"
>      ]
> +    ++ lib.optionals isPy310 [ "test_https_proxy_unsupported_tls_in_tls" ]

Would be nice to have a short comment here
