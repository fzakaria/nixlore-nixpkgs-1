From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 17:40:57 +0000
Message-ID: <405980.rc2091685291@nixpkgs.nixlore.dev>
In-Reply-To: <405980.rc2091676678@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev> <405980.rc2091676678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#discussion_r2091685291
X-GitHub-Login: sarahec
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

I've been using the long form, and had the short form just suggested by a reviewer. I'll keep using the long form from here.

Fixed.
