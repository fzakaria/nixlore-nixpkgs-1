From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixel: 4.1.0 -> 5.1.1 + Add Update Script
Date: Sun, 05 Jan 2025 05:37:29 +0000
Message-ID: <369124.rc1903200249@nixpkgs.nixlore.dev>
In-Reply-To: <369124.patch.bdd148d1207c@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev> <369124.patch.bdd148d1207c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124#discussion_r1903200249
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
> @@ -2,22 +2,33 @@
> [...]
> +    sha256 = "sha256-wIXZd8iujLqbgbV+abWmIfjDgQ8i6nyE5jTAs3OczXM=";
>    };
>  
> -  cargoHash = "sha256-1OsHs0W3ji9Kgpv7nGY9XyGxJ4c0faN2VuFLsdwkgKY=";
> +  cargoHash = "sha256-GJ2UO8MvujRxFjzdt2Tfrlfzv1jot9XCrmfBqTFVngI=";
> +
> +  nativeBuildInputs = [
> +    rustPlatform'.bindgenHook # .override { clang = clang_16; }

```suggestion
    rustPlatform'.bindgenHook
```
This might be intended to indicate what exactly `rustPlatform'` _is_, but it also looks like a commented out alternative idea.
