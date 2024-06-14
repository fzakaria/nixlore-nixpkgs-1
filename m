From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 4.0.1 -> 4.1.0
Date: Fri, 14 Jun 2024 22:19:23 +0000
Message-ID: <319650.rc1640400053@nixpkgs.nixlore.dev>
In-Reply-To: <319650.patch.f5ad08a4d032@nixpkgs.nixlore.dev>
References: <319650@nixpkgs.nixlore.dev> <319650.patch.f5ad08a4d032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319650#discussion_r1640400053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
> @@ -44,14 +45,17 @@ buildPythonPackage rec {
> [...]
>  
>    nativeCheckInputs = [
>      pytestCheckHook
>      mock
>    ];
>  
> -  disabledTests = lib.optionals stdenv.isDarwin [ "test_application_name_db_uri" ];
> +  disabledTests = [

We should really add some comments why we disabled those tests.
