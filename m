From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Thu, 09 May 2024 22:25:54 +0000
Message-ID: <306516.rc1596045813@nixpkgs.nixlore.dev>
In-Reply-To: <306516.patch.f312bdb5d72a@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.patch.f312bdb5d72a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1596045813
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/blenderfarm.nix b/nixos/modules/services/misc/blenderfarm.nix
> @@ -0,0 +1,141 @@
> [...]
> +        rm -f ServerSettings
> +        install -m640 ${configFile} ServerSettings
> +        if [ ! -d "BlenderData/nix-blender-linux64" ]; then
> +          mkdir -p BlenderData/nix-blender-linux64
> +          echo "nix-blender" > VersionCustom
> +        fi
> +        rm -f BlenderData/nix-blender-linux64/blender
> +        ln -s ${cfg.blenderVersion}/bin/blender BlenderData/nix-blender-linux64/blender

```diff
-ln -s ${cfg.blenderVersion}/bin/blender BlenderData/nix-blender-linux64/blender
+ln -s ${lib.getExe cfg.blenderPackage} BlenderData/nix-blender-linux64/blender
```
