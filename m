From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Sat, 02 Dec 2023 23:49:22 +0000
Message-ID: <271693.rc1412896828@nixpkgs.nixlore.dev>
In-Reply-To: <271693.patch.83373b2cbfe4@nixpkgs.nixlore.dev>
References: <271693@nixpkgs.nixlore.dev> <271693.patch.83373b2cbfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271693#discussion_r1412896828
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -22,15 +23,26 @@ buildPythonPackage {
> [...]
>    ];
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)
>    '';
>  
> -  disabledTests = lib.optionals stdenv.isDarwin ([
> +  disabledTests = [ # The follwing three tests fail for unclear reasons.

nit: typo of "following"
