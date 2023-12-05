From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 05 Dec 2023 11:39:18 +0000
Message-ID: <272177.rc1415449506@nixpkgs.nixlore.dev>
In-Reply-To: <272177.patch.8d16281ba045@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev> <272177.patch.8d16281ba045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#discussion_r1415449506
X-GitHub-Login: SuperSandro2000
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

I think separateCheckPhase would be a better name. Also the s would indicate that this checks multiple things, but I think we are only run checkPhase which is usally pytest which is one check.
