From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Test optionless module errors from #131205
Date: Sat, 09 Dec 2023 12:23:57 +0000
Message-ID: <272709.rc1421411877@nixpkgs.nixlore.dev>
In-Reply-To: <272709.patch.afb1a2e3764e@nixpkgs.nixlore.dev>
References: <272709@nixpkgs.nixlore.dev> <272709.patch.afb1a2e3764e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272709#discussion_r1421411877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/error-mkOption-in-submodule-config.nix b/lib/tests/modules/error-mkOption-in-submodule-config.nix
> @@ -0,0 +1,12 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption;
> +in
> +{
> +  options.sub = lib.mkOption {
> +    type = lib.types.submodule {
> +      wrong2 = mkOption {};

I'm so happy that past me introduced this error message because when I first looked at the code here I wondered what was wrong with this expression ;-)
