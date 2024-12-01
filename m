From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Sun, 01 Dec 2024 10:25:19 +0000
Message-ID: <302611.rc1864814484@nixpkgs.nixlore.dev>
In-Reply-To: <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev> <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#discussion_r1864814484
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srs/package.nix b/pkgs/by-name/sr/srs/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  } + "/trunk";
> +
> +  nativeBuildInputs = [ pkg-config ffmpeg perl unzip tcl cmake which autoconf automake makeWrapper];
> +
> +  dontUseCmakeConfigure = true;
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [] ++ lib.optionals stdenv.isLinux ["--generic-linux=on"];

```suggestion
  configureFlags = lib.optionals stdenv.hostPlatform.isLinux ["--generic-linux=on"];
```
