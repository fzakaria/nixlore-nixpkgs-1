From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drumkv1: 0.9.23 -> 1.0.0 (+fix LV2 Qt UI issues)
Date: Mon, 05 Aug 2024 16:42:05 +0000
Message-ID: <326887.rc1704386191@nixpkgs.nixlore.dev>
In-Reply-To: <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
References: <326887@nixpkgs.nixlore.dev> <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326887#discussion_r1704386191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumkv1/default.nix b/pkgs/applications/audio/drumkv1/default.nix
> @@ -1,17 +1,52 @@
> [...]
> +    qt6.qtbase 
> +    qt6.qtwayland 
> +  ];
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config cmake qt6.wrapQtAppsHook ];
> +
> +  cmakeFlags = [ "-DCONFIG_LV2_PORT_CHANGE_REQUEST=false" ]; # disable experimental feature "LV2 port change request"

```suggestion
  cmakeFlags = [
    # disable experimental feature "LV2 port change request"
    "-DCONFIG_LV2_PORT_CHANGE_REQUEST=false"
  ];
```
