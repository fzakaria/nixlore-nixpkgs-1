From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 15:49:33 +0000
Message-ID: <331491.rc1700425255@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700425255
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.materialmaker.org/";
> +    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.x86_64-linux;

There is no `lib.platforms.x86_64-linux;`

```suggestion
    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;
```
