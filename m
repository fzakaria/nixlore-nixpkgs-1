From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wsnsimpy: drop
Date: Wed, 02 Apr 2025 06:27:41 +0000
Message-ID: <395221.rc2024149754@nixpkgs.nixlore.dev>
In-Reply-To: <395221.rc2023780746@nixpkgs.nixlore.dev>
References: <395221@nixpkgs.nixlore.dev> <395221.rc2023780746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395221#discussion_r2024149754
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
> @@ -21,22 +23,39 @@ buildPythonPackage rec {
> [...]
> -  meta = with lib; {
> +  pytestFlags = [
> +    "tests"
> +  ];
> +
> +  disabledTests =
> +    lib.optionals (pythonAtLeast "3.13") [
> +      # Failing on python >= 3.13

Fixed.
