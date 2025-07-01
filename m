From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-launcher: init at 8.2.0
Date: Tue, 01 Jul 2025 13:26:53 +0000
Message-ID: <405452.rc2177607918@nixpkgs.nixlore.dev>
In-Reply-To: <405452.patch.52e82b0b04df@nixpkgs.nixlore.dev>
References: <405452@nixpkgs.nixlore.dev> <405452.patch.52e82b0b04df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405452#discussion_r2177607918
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  reformatVersion' = lib.replaceStrings [ "." ] [ ", " ];
> +
> +  parallel-n64-core-default = (callPackage ./parallel-n64-next.nix { });
> +
> +  parallel-n64-core' =
> +    if parallel-n64-core == null then parallel-n64-core-default else parallel-n64-core;
> +
> +  retroArchAssetsPath = "${retroarch-assets}/share/retroarch/assets";

Small nit:
```suggestion
  # Allow overrides for RetroArch cores and declarative settings
  parallel-n64-core ? (callPackage ./parallel-n64-next.nix { }),
  extraRetroArchSettings ? { },
}:
let
  # Converts a version string like x.y.z to vx.y-z
  reformatVersion = v: "v${lib.versions.majorMinor v}-${lib.versions.patch v}";

  # Converts a version string like x.y.z to x, y, z
  reformatVersion' = lib.replaceStrings [ "." ] [ ", " ];

  retroArchAssetsPath = "${retroarch-assets}/share/retroarch/assets";
```
