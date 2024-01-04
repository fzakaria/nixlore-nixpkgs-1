From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.20.0 -> unstable-2023-12-29, add Qt6 support
Date: Thu, 04 Jan 2024 20:42:08 +0000
Message-ID: <278680.rc1442234871@nixpkgs.nixlore.dev>
In-Reply-To: <278680.patch.ddb6aac521ba@nixpkgs.nixlore.dev>
References: <278680@nixpkgs.nixlore.dev> <278680.patch.ddb6aac521ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278680#discussion_r1442234871
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -1,48 +1,32 @@
> [...]
>  }:
> -mkDerivation rec {
> +let
> +  isQt6 = lib.versions.major qtbase.version == "6";
> +in stdenv.mkDerivation {
>    pname = "sddm";
> -  version = "0.20.0";
> +  version = "unstable-2023-12-29";

```suggestion
  version = "0.20.0-unstable-2023-12-29";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
