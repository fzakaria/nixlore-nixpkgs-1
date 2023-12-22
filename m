From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: fix build when doCheck = false
Date: Fri, 22 Dec 2023 21:33:31 +0000
Message-ID: <275867.rc1435355257@nixpkgs.nixlore.dev>
In-Reply-To: <275867.patch.7834eaf50c2d@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev> <275867.patch.7834eaf50c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867#discussion_r1435355257
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -110,6 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dinstalled_test_prefix=${placeholder "installedTests"}"
>    ] ++ lib.optionals (!enableGeoLocation) [
>      "-Dgeoclue=disabled"
> +  ] ++ lib.optionals (!doCheck) [

```suggestion
  ] ++ lib.optionals (!finalAttrs.doCheck) [
```
