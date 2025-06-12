From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.benchopt: init at 1.6.0
Date: Thu, 12 Jun 2025 07:03:09 +0000
Message-ID: <401838.rc2141874192@nixpkgs.nixlore.dev>
In-Reply-To: <401838.rc2069897967@nixpkgs.nixlore.dev>
References: <401838@nixpkgs.nixlore.dev> <401838.rc2069897967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401838#discussion_r2141874192
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ubelt/default.nix b/pkgs/development/python-modules/ubelt/default.nix
> @@ -51,11 +51,16 @@ buildPythonPackage rec {
> [...]
> +    [
> +      # fails on python 3.13, see https://github.com/Erotemic/ubelt/issues/157
> +      "import_module_from_name"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # fail due to sandbox environment
> +      "CacheStamp.expired"
> +      "userhome"

I tried this and it works locally, but it still seems to be failing on borg: https://github.com/NixOS/nixpkgs/pull/401838/checks?check_run_id=43429648025

I'll revert.
