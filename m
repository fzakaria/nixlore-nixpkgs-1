From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scales: run tests using pytestCheckHook
Date: Thu, 22 Aug 2024 14:29:09 +0000
Message-ID: <334466.rc1727170952@nixpkgs.nixlore.dev>
In-Reply-To: <334466.patch.9c099290d159@nixpkgs.nixlore.dev>
References: <334466@nixpkgs.nixlore.dev> <334466.patch.9c099290d159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334466#discussion_r1727170952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scales/default.nix b/pkgs/development/python-modules/scales/default.nix
> @@ -16,11 +17,23 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
>    propagatedBuildInputs = [ six ];
>  
> -  # No tests included
> -  doCheck = false;
> +  preCheck = ''

This should be done in postPatch so that we notice early if it doesn't apply anymore
