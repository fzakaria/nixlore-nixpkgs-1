From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 21:09:47 +0000
Message-ID: <308426.rc1588390536@nixpkgs.nixlore.dev>
In-Reply-To: <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1588390536
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +let
> +  inherit (stdenv) targetPlatform;
> +  ARCH = if targetPlatform.isArch64 then "arm64" else "x64";
> +in stdenv.mkDerivation (finalAttrs: {
> +  pname = "nextcloud-client-bin";
> +  version = "3.13.0";
> +  src = fetchurl {
> +    url = "https://github.com/nextcloud-releases/desktop/releases/latest/download/Nextcloud-3.13.0.pkg";

```suggestion
    url = "https://github.com/nextcloud-releases/desktop/releases/download/v${finalAttrs.version}/Nextcloud-${finalAttrs.version}.pkg";
```
