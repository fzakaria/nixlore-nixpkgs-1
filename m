From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Sun, 27 Oct 2024 15:17:08 +0000
Message-ID: <337010.rc1818122214@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1818122214
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    cd build/linux
> +    export AS=nasm
> +  '';
> +
> +  configureFlags = [
> +    (lib.enableFeature (!stdenv.hostPlatform.isStatic) "shared")
> +    "--system-libdavs2"
> +  ];

```suggestion
  configureFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
    (lib.enableFeature true "shared")
    "--system-libdavs2"
  ];
```
