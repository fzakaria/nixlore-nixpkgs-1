From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dput-ng: Add missing dependency python3Packages.distro-info, install required configuration files
Date: Thu, 09 Oct 2025 22:22:59 +0000
Message-ID: <417346.rc2418082289@nixpkgs.nixlore.dev>
In-Reply-To: <417346.patch.ffdcfb6c5ccf@nixpkgs.nixlore.dev>
References: <417346@nixpkgs.nixlore.dev> <417346.patch.ffdcfb6c5ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417346#discussion_r2418082289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
> @@ -20,6 +20,10 @@ python3.pkgs.buildPythonApplication {
>      hash = "sha256-zrH4h4C4y3oTiOXsidFv/rIJNzCdV2lqzNEg0SOkX4w=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace  dput/core.py --replace-fail /usr/share/dput-ng "$out/share/dput-ng"

```suggestion
    substituteInPlace dput/core.py --replace-fail /usr/share/dput-ng "$out/share/dput-ng"
```
