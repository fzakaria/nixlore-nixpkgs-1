From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalker: fix build by patching cargo lock
Date: Sun, 20 Apr 2025 14:22:25 +0000
Message-ID: <400068.rc2051735381@nixpkgs.nixlore.dev>
In-Reply-To: <400068.patch.88c60571f5cf@nixpkgs.nixlore.dev>
References: <400068@nixpkgs.nixlore.dev> <400068.patch.88c60571f5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400068#discussion_r2051735381
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalker/package.nix b/pkgs/by-name/ka/kalker/package.nix
> @@ -19,7 +20,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  cargoHash = "sha256-IYxgh6ni3BFnocHGKwKUqgSC2xUjn0b/4pBqRC5iY8U=";
> +  cargoHash = "sha256-LEP2ebthwtpPSRmJt0BW/T/lB6EE+tylyVv+PDt8UoQ=";
> +
> +  cargoPatches = [
> +    # Fixes build issue by just running cargo update
> +    # Can be removed on next release
> +    (fetchpatch {
> +      name = "bump_cargo_deps";

```suggestion
      name = "bump_cargo_deps.patch";
```
