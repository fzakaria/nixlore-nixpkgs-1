From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.google-cloud-bigquery: cleanup, fix
Date: Mon, 21 Apr 2025 18:45:43 +0000
Message-ID: <400528.rc2052850542@nixpkgs.nixlore.dev>
In-Reply-To: <400528.rc2052838815@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev> <400528.rc2052838815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528#discussion_r2052850542
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
> @@ -69,21 +58,11 @@ buildPythonPackage rec {
> [...]
> -    "test_events"
> -    "test_extra_dict_on_event"
> -  ];
> -
>    pythonImportsCheck = [ "dbt_common" ];
>  
> +  # No tests in the pypi archive
> +  doCheck = false;

Notably, the nativeCheckInputs are not a part of the build closure when doCheck=false
