From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Fri, 03 Apr 2026 18:35:14 +0000
Message-ID: <390356.rc3033909705@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3033909705
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  postBuild = ''
> +    patchShebangs --build "releases/gaiasky-${finalAttrs.version}.${finalAttrs.version}"/gaiasky
> +
> +    # Exclude copyExecutable so that it doesn't overwrite the patched files.
> +    gradleFlags="" gradle :core:generateManPage -x :core:copyExecutables
> +
> +    patchShebangs "releases/gaiasky-${finalAttrs.version}.${finalAttrs.version}"/gaiasky
> +    # exit 1

```suggestion
```
