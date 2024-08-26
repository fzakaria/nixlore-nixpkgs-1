From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.http: init at 0.2.1
Date: Mon, 26 Aug 2024 08:47:59 +0000
Message-ID: <336544.rc1730918565@nixpkgs.nixlore.dev>
In-Reply-To: <336544.rc1730653017@nixpkgs.nixlore.dev>
References: <336544@nixpkgs.nixlore.dev> <336544.rc1730653017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336544#discussion_r1730918565
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
> @@ -1,4 +1,6 @@
> -{ lib, buildDunePackage, coqPackages, version ? "20231231" }:
> +{ lib, buildDunePackage, coqPackages, version ? "20240715" }:
> +# for some packages such as coqPackages.json, the default version
> +# above must be kept in sync with the default version in coqPackages.MenhirLib

Makes sense. In fact, it's a nightmare to get the versions to align whereas it doesn't seem to be fundamentally required. Let's just copy what CompCert is doing.
If https://github.com/coq-community/coq-nix-toolbox/pull/250 confirm this works, we should be good.
