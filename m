From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: adding option to build R library
Date: Tue, 07 Nov 2023 22:31:59 +0000
Message-ID: <265989.rc1385671837@nixpkgs.nixlore.dev>
In-Reply-To: <265989.patch.7cddda227d30@nixpkgs.nixlore.dev>
References: <265989@nixpkgs.nixlore.dev> <265989.patch.7cddda227d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265989#discussion_r1385671837
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -79,24 +108,45 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-DCMAKE_BINARY_DIR=$out"
>      "-DCMAKE_POSITION_INDEPENDENT_CODE=on"
> -    "-DCATBOOST_COMPONENTS=app;libs${lib.optionalString pythonSupport ";python-package"}"
> +    "-DCATBOOST_COMPONENTS=app;libs${lib.optionalString pythonSupport ";python-package"}${lib.optionalString rLibrary ";R-package"}"

Python & r support look like they're mutually exclusive? Might be worth asserting.
