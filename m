From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Mon, 14 Oct 2024 19:09:48 +0000
Message-ID: <346397.rc1799967950@nixpkgs.nixlore.dev>
In-Reply-To: <346397.patch.ce2c071f8d65@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev> <346397.patch.ce2c071f8d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#discussion_r1799967950
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -113,6 +114,11 @@ buildPythonPackage rec {
>        # don't run benchmarks
>        "test_import_time"
>      ]
> +    # these tests fail with python310 but succeeds with 11+
> +    ++ lib.optionals isPy310 [

What about 3.9?
