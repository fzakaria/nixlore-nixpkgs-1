From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.http: init at 0.2.1
Date: Mon, 26 Aug 2024 04:34:56 +0000
Message-ID: <336544.rc1730653017@nixpkgs.nixlore.dev>
In-Reply-To: <336544@nixpkgs.nixlore.dev>
References: <336544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336544#discussion_r1730653017
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
> @@ -1,4 +1,6 @@
> -{ lib, buildDunePackage, coqPackages, version ? "20231231" }:
> +{ lib, buildDunePackage, coqPackages, version ? "20240715" }:
> +# for some packages such as coqPackages.json, the default version
> +# above must be kept in sync with the default version in coqPackages.MenhirLib

This comment requires too much (and unnecessary) coupling between ocamlPackages and coqPackages. I’d recommend to put this constraint where it belongs, i.e., according to this comment in the `coqPackages.json` derivation.
