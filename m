From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: fix build failure
Date: Wed, 20 Nov 2024 07:15:06 +0000
Message-ID: <357482.rc1849674217@nixpkgs.nixlore.dev>
In-Reply-To: <357482.patch.7d6d354a1535@nixpkgs.nixlore.dev>
References: <357482@nixpkgs.nixlore.dev> <357482.patch.7d6d354a1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357482#discussion_r1849674217
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -67,12 +69,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  '';
>  
>    nativeBuildInputs = [
>      wrapGAppsHook3
>      pkg-config
>      cargo-tauri_1.hook
>      desktop-file-utils
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
This can also remove a bit of overhead from the script-based wrapper
