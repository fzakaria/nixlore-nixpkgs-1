From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 00:11:04 +0000
Message-ID: <386453.rc1976755936@nixpkgs.nixlore.dev>
In-Reply-To: <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev> <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#discussion_r1976755936
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Blackvoxel";
> +    repo = "Blackvoxel";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
> +  };
> +
> +  patches = [ ./remove-m64.patch ];

suggestion: use `substituteInPlace` if you only need to remove the same string over multiple lines.
```nix
postPatch = ''
    substituteInPlace <TARGET-FILE> --replace-fail "-m64" ""
'';
```
