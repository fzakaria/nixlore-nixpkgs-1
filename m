From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 17:57:30 +0000
Message-ID: <285089.rc1477105959@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.0bcb05228423@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.0bcb05228423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477105959
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.nix b/pkgs/test/nixpkgs-check-by-name/src/eval.nix
> @@ -76,6 +76,7 @@ let
>          CallPackage = {
>            call_package_variant = value._callPackageVariant;
>            is_derivation = pkgs.lib.isDerivation value;
> +          location = builtins.unsafeGetAttrPos name pkgs;

Neat. I like this little bridge to find what defines things.
