From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Test optionless module errors from #131205
Date: Sat, 09 Dec 2023 13:14:13 +0000
Message-ID: <272709.rc1421419464@nixpkgs.nixlore.dev>
In-Reply-To: <272709.rc1421412533@nixpkgs.nixlore.dev>
References: <272709@nixpkgs.nixlore.dev> <272709.rc1421412533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272709#discussion_r1421419464
X-GitHub-Login: roberth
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

Originally I believed this would affect the error, but the error doesn't go into this detail, and that might be for good reason, not to be tripped up by other errors. We'd have to parse those things as options to say anything about them, but that's making an assumption that they really are, and that this _config_ won't throw a worse exception on us.
For now the error condition is basically "you have configs but no options whatsoever" and the error message reflects that level of detail.
