From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 18:19:21 +0000
Message-ID: <405980.rc2091741020@nixpkgs.nixlore.dev>
In-Reply-To: <405980.rc2091676678@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev> <405980.rc2091676678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#discussion_r2091741020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -37,17 +35,24 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  disabledTests =
> +    [
> +      # TimeoutError
> +      "test_idle"
> +      "test_idle_start__exits_queue_get_without_timeout_error"
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

Please always use the long form: https://github.com/NixOS/nixpkgs/pull/341407
