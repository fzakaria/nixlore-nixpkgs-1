From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Fri, 05 Jan 2024 12:43:42 +0000
Message-ID: <277459.rc1442827738@nixpkgs.nixlore.dev>
In-Reply-To: <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1442827738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    cp -R ${frontend-build}/dist/** dist
> +  '';
> +
> +  # copy the frontend static resources to final build directory
> +  # Also modify tauri.conf.json so that it expects the resources at the new location
> +  postPatch = ''
> +    substituteInPlace ./tauri.conf.json --replace '"distDir": "../dist",' '"distDir": "dist",'
> +    substituteInPlace ./tauri.conf.json --replace '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'

```suggestion
    substituteInPlace ./tauri.conf.json \
      --replace '"distDir": "../dist",' '"distDir": "dist",' \
      --replace '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'
```
