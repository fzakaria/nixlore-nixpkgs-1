From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etebase: fix runtime crash due to wrong pydantic..
Date: Tue, 06 Feb 2024 17:14:51 +0000
Message-ID: <283319.rc1480281556@nixpkgs.nixlore.dev>
In-Reply-To: <283319.rc1480072997@nixpkgs.nixlore.dev>
References: <283319@nixpkgs.nixlore.dev> <283319.rc1480072997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283319#discussion_r1480281556
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -9,13 +8,22 @@
> [...]
>  , psycopg2
>  , nix-update-script
> +, nixosTests
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  python = python3.override {

WDYM? We are using this python for the default package. Users could still override for custom packages as needed?
