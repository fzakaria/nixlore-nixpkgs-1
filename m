From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyp: 1.1.0 -> 1.2.0
Date: Fri, 08 Mar 2024 14:57:05 +0000
Message-ID: <292693.rc1517825435@nixpkgs.nixlore.dev>
In-Reply-To: <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev> <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693#discussion_r1517825435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
> @@ -1,56 +1,68 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> -  pname = "pyp";
> -  version = "1.2.0";
> -  format = "pyproject";
> +let
> +  finalAttrs = {

There is really no point in this custom finalAttrs construction. We should work torwards enabling it with buildPythonPackage instead.
