From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.traits: fix build
Date: Sun, 19 Jan 2025 04:35:17 +0000
Message-ID: <373698.rc1921415621@nixpkgs.nixlore.dev>
In-Reply-To: <373698.patch.9f99c0e05ef3@nixpkgs.nixlore.dev>
References: <373698@nixpkgs.nixlore.dev> <373698.patch.9f99c0e05ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373698#discussion_r1921415621
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
> @@ -17,15 +19,22 @@ buildPythonPackage rec {
>      hash = "sha256-qbv9ngwIt94H6G72TmnLlqKcIQWkO/gyzYsWL6HiL0Q=";
>    };
>  
> -  # Circular dependency
> -  doCheck = false;
> +  patches = [
> +    (fetchpatch {

```suggestion
    (fetchpatch2 {
```
