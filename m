From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 13:27:45 +0000
Message-ID: <331491.rc1703199882@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1703195677@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1703195677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703199882
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  meta = {
> +    homepage = "https://www.materialmaker.org/";
> +    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.darwin ++ (lib.intersectLists lib.platforms.linux lib.platforms.x86_64);
> +    maintainers = with lib.maintainers; [ aurreland ];
> +    mainProgram = "material-maker";
> +    outputsToInstall = finalAttrs.outputs;

So we should move 
```
cp -r $src/doc $out/share
cp -r $src/examples $examples
```
into the for loop ?
