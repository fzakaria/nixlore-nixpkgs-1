From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages_8_19.autosubst-ocaml: init at 1.1
Date: Tue, 12 Nov 2024 08:29:10 +0000
Message-ID: <355194.rc1837671623@nixpkgs.nixlore.dev>
In-Reply-To: <355194.rc1837654975@nixpkgs.nixlore.dev>
References: <355194@nixpkgs.nixlore.dev> <355194.rc1837654975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355194#discussion_r1837671623
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/autosubst-ocaml/default.nix b/pkgs/development/coq-modules/autosubst-ocaml/default.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  mkCoqDerivation,
> +  coq,
> +  version ? null,
> +}:
> +
> +mkCoqDerivation {

Hi @vbgl. Thanks for the review! Since it relates to specific coq version (specifically 8.19) and it depends on the coq package from opam in a normal setup, I thought it should use `mkCoqDerivation`. In fact, I struggled with `buildDunePackage` due to some coq dependency before I switched to `mkCoqDerivation`. But I am happy to change it to `buildDunePackage` and I just don't know what is the best practice. Would you like to help me change it?
