From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-applets: backport upstream bugfix
Date: Sat, 12 Jul 2025 14:38:59 +0000
Message-ID: <424604.rc2202702736@nixpkgs.nixlore.dev>
In-Reply-To: <424604.patch.e7e4299e2bee@nixpkgs.nixlore.dev>
References: <424604@nixpkgs.nixlore.dev> <424604.patch.e7e4299e2bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424604#discussion_r2202702736
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
> @@ -32,6 +33,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-wWs3B5hh2DP93i+4gGDTi+7NT4bj8ULJ+fT95sXxUdg=";
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/pop-os/cosmic-applets/commit/b6bb982f2dace0a3d19c78b4b4247760a8010d5b.patch";
> +      hash = "sha256-sVgHc0X0GLwNxI8CBcuJCsK5+h0WAXnMZoZkqzKyO1c=";

```suggestion
    (fetchpatch2 {
      name = "fix-bluetooth-high-cpu-usage.patch";
      url = "https://github.com/pop-os/cosmic-applets/commit/b6bb982f2dace0a3d19c78b4b4247760a8010d5b.patch?full_index=1";
      hash = "sha256-S5F9rqYrB38T9R6i/n/j3s79Xeh6BMmNkC+E2kTsus4=";
```
