From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Test optionless module errors from #131205
Date: Sat, 09 Dec 2023 12:29:49 +0000
Message-ID: <272709.rc1421412533@nixpkgs.nixlore.dev>
In-Reply-To: <272709.patch.afb1a2e3764e@nixpkgs.nixlore.dev>
References: <272709@nixpkgs.nixlore.dev> <272709.patch.afb1a2e3764e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272709#discussion_r1421412533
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

While we're at it, it may also be reasonable to test that the correct error gets thrown for the nested case.
