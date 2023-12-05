From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Tue, 05 Dec 2023 15:47:22 +0000
Message-ID: <272199.rc1415843937@nixpkgs.nixlore.dev>
In-Reply-To: <272199.patch.34c4aa733039@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev> <272199.patch.34c4aa733039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#discussion_r1415843937
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cobs/default.nix b/pkgs/development/python-modules/cobs/default.nix
> @@ -37,6 +37,6 @@ buildPythonPackage rec {
>      '';
>      homepage = "https://github.com/cmcqueen/cobs-python/";
>      license = licenses.mit;
> -    maintainers = [ teams.ororatech ];
> +    maintainers = teams.ororatech.members;

checkMeta checks for a list of attrs, not a list of maintainer entries.

There's a todo to use the maintainer type

https://github.com/NixOS/nixpkgs/blob/70475eb9dd8e0a3b7138cf829f96cb404fa1d94b/pkgs/stdenv/generic/check-meta.nix#L310
