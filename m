From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Wed, 02 Apr 2025 06:26:53 +0000
Message-ID: <394954.rc2024148886@nixpkgs.nixlore.dev>
In-Reply-To: <394954.rc2023663272@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.rc2023663272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2024148886
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
> @@ -21,22 +23,39 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  disabledTests =
> +    lib.optionals (pythonAtLeast "3.13") [
> +      # Failing on python >= 3.13
> +      "test_exception_chaining"
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [

Fixed.
