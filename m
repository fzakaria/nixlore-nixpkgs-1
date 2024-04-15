From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 04:34:13 +0000
Message-ID: <304116.rc1565169309@nixpkgs.nixlore.dev>
In-Reply-To: <304116.rc1565125710@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.rc1565125710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1565169309
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -101,11 +101,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    owner = "blender";
> +    repo = "blender-addons";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-cFsiGpJszW2DTYKmMsgaTCV0xOYjppHQ3s3DM/Lw78s=";
> +
> +    postFetch = ''
> +      patch -p3 -d $out < ${./draco-addon.patch}
> +    '';

I'm unable to apply the patch after the addons repository is copied during prePatch

```console
[...]
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/action_map.py' -> 'scripts/addons/viewport_vr_preview/action_map.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/action_map_io.py' -> 'scripts/addons/viewport_vr_preview/action_map_io.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/defaults.py' -> 'scripts/addons/viewport_vr_preview/defaults.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/gui.py' -> 'scripts/addons/viewport_vr_preview/gui.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/operators.py' -> 'scripts/addons/viewport_vr_preview/operators.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/properties.py' -> 'scripts/addons/viewport_vr_preview/properties.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/versioning.py' -> 'scripts/addons/viewport_vr_preview/versioning.py'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/configs' -> 'scripts/addons/viewport_vr_preview/configs'
'/nix/store/8ajw93xhsg3jjwbkg6gcmvjgmcwyyicv-source/viewport_vr_preview/configs/default.py' -> 'scripts/addons/viewport_vr_preview/configs/default.py'
applying patch /nix/store/n9qy663v0sqgv5f6w4w66xd0d4qz4a35-draco.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 1118 (offset 220 lines).
File scripts/addons/io_scene_gltf2/io/com/gltf2_io_draco_compression_extension.py is read-only; trying to patch anyway
patch: **** Can't create temporary file scripts/addons/io_scene_gltf2/io/com/gltf2_io_draco_compression_extension.py.ozJEwGx : Permission denied
```
