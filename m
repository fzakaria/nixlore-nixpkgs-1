From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-client: fix bounds
Date: Tue, 21 Jan 2025 02:02:12 +0000
Message-ID: <375138.rc1922973731@nixpkgs.nixlore.dev>
In-Reply-To: <375138.rc1922894898@nixpkgs.nixlore.dev>
References: <375138@nixpkgs.nixlore.dev> <375138.rc1922894898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375138#discussion_r1922973731
X-GitHub-Login: mpscholten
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

thanks, good points, just fixed :+1:
