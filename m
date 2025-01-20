From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-client: fix bounds
Date: Mon, 20 Jan 2025 22:50:14 +0000
Message-ID: <375138.rc1922894898@nixpkgs.nixlore.dev>
In-Reply-To: <375138.patch.d2712b877f9a@nixpkgs.nixlore.dev>
References: <375138@nixpkgs.nixlore.dev> <375138.patch.d2712b877f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375138#discussion_r1922894898
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3069,4 +3069,14 @@ self: super: {
>      "--extra-include-dirs=${lib.getDev pkgs.opencascade-occt}/include/opencascade"
>    ] super.opencascade-hs;
>  
> +  # https://github.com/haskell-grpc-native/http2-client/pull/96
> +  http2-client = overrideCabal (drv: {
> +    patches = drv.patches or [ ] ++ [
> +      (pkgs.fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/haskell-grpc-native/http2-client/pull/96.patch";

Please use a patch url that includes the commit hash so the patch is at least somewhat reproducible: <https://github.com/haskell-grpc-native/http2-client/commit/952a57d1138dc31863a5e387dbda67cbdfcfd9f4.patch>

Also, it is good practice to give the patch a meaninful `name`, so it's clear what it does in the build output.
