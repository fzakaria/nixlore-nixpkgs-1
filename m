From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Fri, 02 Aug 2024 08:06:56 +0000
Message-ID: <331491.rc1701468407@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1701468407
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://www.materialmaker.org/";
> +    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.darwin ++ (lib.intersectLists lib.platforms.linux lib.platforms.x86_64);

```suggestion
    platforms = lib.platforms.darwin ++ (lib.intersectLists lib.platforms.linux lib.platforms.x86_64);
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```

See https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance
