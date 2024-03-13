From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Wed, 13 Mar 2024 21:44:03 +0000
Message-ID: <295447.rc1523951776@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1523951776
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -1,52 +1,48 @@
> [...]
>  
> -  src = appimageTools.extract {
> -    inherit pname version;
> -    src = fetchurl {
> -      url = "https://github.com/Dygmalab/Bazecor/releases/download/v${version}/Bazecor-${version}-x64.AppImage";
> -      hash = "sha256-qve5xxhhyVej8dPDkZ7QQdeDUmqGO4pHJTykbS4RhAk=";
> -    };
> +  appimageContents = appimageTools.extractType2 {

The nixpkgs docs say

> In the past, `appimageTools` provided both `extractType1` and `extractType2`, to be used depending on the type of AppImage that was being extracted. However, [those were unified early 2020](https://github.com/NixOS/nixpkgs/pull/81572), meaning that both `extractType1` and `extractType2` have the same behaviour as `extract` now.

and the examples also use `appimageTools.extract`.
