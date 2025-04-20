From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalker: fix build by patching cargo lock
Date: Sun, 20 Apr 2025 14:22:31 +0000
Message-ID: <400068.rc2051735401@nixpkgs.nixlore.dev>
In-Reply-To: <400068.patch.88c60571f5cf@nixpkgs.nixlore.dev>
References: <400068@nixpkgs.nixlore.dev> <400068.patch.88c60571f5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400068#discussion_r2051735401
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalker/package.nix b/pkgs/by-name/ka/kalker/package.nix
> @@ -19,7 +20,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +  cargoPatches = [
> +    # Fixes build issue by just running cargo update
> +    # Can be removed on next release
> +    (fetchpatch {
> +      name = "bump_cargo_deps";
> +      url = "https://github.com/PaddiM8/kalker/commit/81bf66950a9dfeca4ab5fdd12774c93e40021eb1.patch";
> +      sha256 = "sha256-XT8jXTMIMOFw8OieoQM7IkUqw3SDi1c9eE1cD15BI9I=";

```suggestion
      hash = "sha256-XT8jXTMIMOFw8OieoQM7IkUqw3SDi1c9eE1cD15BI9I=";
```
