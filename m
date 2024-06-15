From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrf-udev: init at 1.0.1
Date: Sat, 15 Jun 2024 18:30:00 +0000
Message-ID: <319026.rc1641350174@nixpkgs.nixlore.dev>
In-Reply-To: <319026.patch.7f28d49b484e@nixpkgs.nixlore.dev>
References: <319026@nixpkgs.nixlore.dev> <319026.patch.7f28d49b484e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319026#discussion_r1641350174
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrf-udev/package.nix b/pkgs/by-name/nr/nrf-udev/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r nrf-udev_1.0.1-all/lib $out

```suggestion
    cp -r nrf-udev_${finalAttrs.version}-all/lib $out
```
or 
```suggestion
    cp -r nrf-udev_*/lib $out
```
?
