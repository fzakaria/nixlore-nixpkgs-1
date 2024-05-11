From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 10:59:59 +0000
Message-ID: <310810.rc1597425268@nixpkgs.nixlore.dev>
In-Reply-To: <310810.r2051181249@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.r2051181249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597425268
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, unzip
> +, lib
> +, tree
> +, stdenv
> +}:
> +
> +let
> +  bits = if stdenv.hostPlatform.system == "x86_64-linux" then "x64" else "ia32";

```suggestion
  bits = if stdenv.is64bit then "x64" else "ia32";
```
