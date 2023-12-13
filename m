From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway*: move to pkgs/by-name && swayfx: wrap like sway
Date: Wed, 13 Dec 2023 21:23:07 +0000
Message-ID: <273762.rc1425898992@nixpkgs.nixlore.dev>
In-Reply-To: <273762.patch.376998128e22@nixpkgs.nixlore.dev>
References: <273762@nixpkgs.nixlore.dev> <273762.patch.376998128e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273762#discussion_r1425898992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayfx/package.nix b/pkgs/by-name/sw/swayfx/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    isNixOS
> +    enableXWayland
> +    dbusSupport
> +    ;
> +  sway-unwrapped = swayfx-unwrapped;
> +}).overrideAttrs
> +  {
> +    name = "swayfx-${swayfx-unwrapped.version}";

```suggestion
    name = "swayfx-${swayfx-unwrapped.version}";
    inherit (swayfx-unwrapped) version;
```
or is this already set?
