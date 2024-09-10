From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlayed: init at 0.5.0
Date: Tue, 10 Sep 2024 22:04:55 +0000
Message-ID: <340991.rc1752786200@nixpkgs.nixlore.dev>
In-Reply-To: <340991.patch.19618599793f@nixpkgs.nixlore.dev>
References: <340991@nixpkgs.nixlore.dev> <340991.patch.19618599793f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340991#discussion_r1752786200
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overlayed/webui.nix b/pkgs/by-name/ov/overlayed/webui.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "overlayed-webui";
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    src = "${finalAttrs.src}/apps/desktop";
> +    version = finalAttrs.version;
> +    pname = finalAttrs.pname;
> +    hash = "sha256-FBJrVXTgKh8Op7TiZjA/i2LY2OOIKmqGR+GwGUecqVI=";
> +  };

`pnpm-lock.yaml` is not located inside `apps/desktop`.
This only seemed to work because you forgot to invalidate the hash after changing the attrset of the FOD.

Also, currently the `version` doesn't seem to affect the output name of the FOD.
(Though that might change in the future, so you can also inherit the version if you want to)

```suggestion
  pnpmDeps = pnpm.fetchDeps {
    inherit (finalAttrs) pname src;
    hash = "sha256-FBJrVXTgKh8Op7TiZjA/i2LY2OOIKmqGR+GwGUecqVI=";
  };
```
