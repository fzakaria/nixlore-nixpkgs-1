From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Test optionless module errors from #131205
Date: Sat, 09 Dec 2023 17:25:19 +0000
Message-ID: <272709.rc1421495793@nixpkgs.nixlore.dev>
In-Reply-To: <272709.rc1421412533@nixpkgs.nixlore.dev>
References: <272709@nixpkgs.nixlore.dev> <272709.rc1421412533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272709#discussion_r1421495793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/error-mkOption-in-config.nix b/lib/tests/modules/error-mkOption-in-config.nix
> @@ -0,0 +1,10 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption;
> +in
> +{
> +  wrong1 = mkOption {
> +  };
> +  nest.wrong2 = mkOption {

> For now the error condition is basically "you have configs but no options whatsoever" and the error message reflects that level of detail.

Agreed. And I think considering that
* this option is already declared in this test fixture
* it's a slightly more special case since it's not at the top-level, but nested

it might be a good idea to check that the `It seems as if you.re trying to declare an option by placing it into .config. rather than .options` message also appears when trying to evaluate `config.nest.wrong2`.
