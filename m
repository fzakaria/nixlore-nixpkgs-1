From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 17:41:53 +0000
Message-ID: <386453.rc1977922423@nixpkgs.nixlore.dev>
In-Reply-To: <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev> <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#discussion_r1977922423
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  postBuild = ''
> +    convert gui/gametype_back.bmp blackvoxel.png
> +  '';
> +
> +  installFlags = [
> +    "doinstall=true"
> +    "BV_DATA_INSTALL_DIR=$(out)/data"
> +    "BV_BINARY_INSTALL_DIR=$(out)/bin"

```suggestion
    "BV_DATA_INSTALL_DIR=${placeholder "out"}/data"
    "BV_BINARY_INSTALL_DIR=${placeholder "out"}/bin"
```
