From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Tue, 08 Oct 2024 10:48:31 +0000
Message-ID: <342372.rc1791647017@nixpkgs.nixlore.dev>
In-Reply-To: <342372.rc1761701140@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.rc1761701140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1791647017
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -61,11 +61,17 @@ let
> [...]
> -  failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
> +  failedAssertions = let
> +    assertions = lib.collect' (x: builtins.isAttrs x && x ? message && !(x.assertion or true) && (x.enable or false)) config.assertions;
> +  in map (x: "assertions." + (lib.concatStringsSep "." x.path) + ":\n" + x.value.message) assertions;
> +
> +  failedWarnings = let
> +    warnings = lib.collect' (x: builtins.isAttrs x && x ? message && (x.condition or false) && (x.enable or false)) config.warnings;
> +  in map (x: "warnings." (lib.concatStringsSep "." x.path) + ":\n" + x.value.message) warnings;

Sorry I didn't catch this comment earlier. We have `lib.showOption` for this.
