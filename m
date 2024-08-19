From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Mon, 19 Aug 2024 13:22:56 +0000
Message-ID: <335342.rc1721783114@nixpkgs.nixlore.dev>
In-Reply-To: <335342.patch.be83fcde7dae@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev> <335342.patch.be83fcde7dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#discussion_r1721783114
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -277,6 +278,12 @@ self = stdenv.mkDerivation {
>          fi
>          touch $out
>        '';
> +
> +      /** Intended to test `lib`, but also a good smoke test for Nix */
> +      nixpkgs-lib = import ../../../../lib/tests/test-with-nix.nix {

Is there a method for calling this test without referring to files outside `nix/` dirtree, _à la_ [RFC 140](https://github.com/NixOS/rfcs/pull/140)?
