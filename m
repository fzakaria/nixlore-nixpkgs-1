From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpl: 1.10 -> 1.15.5
Date: Thu, 22 Feb 2024 13:00:22 +0000
Message-ID: <290482.rc1499206746@nixpkgs.nixlore.dev>
In-Reply-To: <290482.patch.afc0e00116da@nixpkgs.nixlore.dev>
References: <290482@nixpkgs.nixlore.dev> <290482.patch.afc0e00116da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290482#discussion_r1499206746
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
> @@ -1,38 +1,48 @@
> -{ lib, fetchFromGitHub, python3Packages }:
> -
> +{ lib, fetchPypi, fetchFromGitHub, python3Packages }:
> +
> +let
> +  chainstream = python3Packages.buildPythonPackage rec {

this should be packaged properly else it's not easily overridable .
