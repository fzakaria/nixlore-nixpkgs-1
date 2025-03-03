From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 00:11:56 +0000
Message-ID: <386453.rc1976756192@nixpkgs.nixlore.dev>
In-Reply-To: <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev> <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#discussion_r1976756192
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Sci-Fi game with industry and automation";
> +    homepage = "https://www.blackvoxel.com";
> +    changelog = "https://github.com/Blackvoxel/Blackvoxel/releases/tag/${finalAttrs.version}";
> +    license = with lib.licenses; [ gpl3Plus ];

`license` meta-attribute can be either a single element or a list.

```suggestion
    license = lib.licenses.gpl3Plus;
```
