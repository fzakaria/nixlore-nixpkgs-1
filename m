From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.buienradar: 1.0.7 -> 1.0.9
Date: Fri, 07 Mar 2025 19:47:04 +0000
Message-ID: <387991.rc1985601637@nixpkgs.nixlore.dev>
In-Reply-To: <387991.patch.840d047d531b@nixpkgs.nixlore.dev>
References: <387991@nixpkgs.nixlore.dev> <387991.patch.840d047d531b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387991#discussion_r1985601637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buienradar/default.nix b/pkgs/development/python-modules/buienradar/default.nix
> @@ -33,7 +36,13 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    requests-mock
> +    syrupy
> +  ];
> +
> +  pytestFlagsArray = [ "--snapshot-update" ];

That's like not running the syrupy tests.
