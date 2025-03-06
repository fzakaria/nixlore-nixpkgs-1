From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdevelop: init at 5.5.224
Date: Thu, 06 Mar 2025 02:02:03 +0000
Message-ID: <386320.rc1982467682@nixpkgs.nixlore.dev>
In-Reply-To: <386320.rc1980575219@nixpkgs.nixlore.dev>
References: <386320@nixpkgs.nixlore.dev> <386320.rc1980575219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386320#discussion_r1982467682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      fetchurl {
> +        url = "https://github.com/4ian/GDevelop/releases/download/v${version}/GDevelop-5-${version}.AppImage";
> +        sha256 = "sha256-/o7Yyu5BjRfpg4Tl0ZwN6/KD9Kg4LcEmUqlO7NE/dew=";
> +      }
> +    else
> +      throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
> +
> +  appimageContents = appimageTools.extractType1 { inherit name src; };

I just checked. This function supports pname and version, so we can just use that and remove name completely. Also extractType1 is just an alias for extractType2, so we should use that one.
