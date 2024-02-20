From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 20 Feb 2024 09:44:53 +0000
Message-ID: <272177.rc1495522603@nixpkgs.nixlore.dev>
In-Reply-To: <272177.rc1415449506@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev> <272177.rc1415449506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#discussion_r1495522603
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -96,7 +96,10 @@
>  
>  , meta ? {}
>  
> -, passthru ? {}
> +# Whether to run tests in a separate passthru.tests derivation.
> +# A test derivation will be added to `passthru.tests` when `separateChecks = true`.
> +, separateChecks ? false

`separateCheckPhase` implies that you are setting a phase, not that you are affecting _how_ that phase is executed.
