From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcool-qingke-huangyou: init at 1.000
Date: Thu, 03 Jul 2025 09:02:38 +0000
Message-ID: <422006.rc2182255891@nixpkgs.nixlore.dev>
In-Reply-To: <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
References: <422006@nixpkgs.nixlore.dev> <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422006#discussion_r2182255891
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/fonts/truetype/
> +    install -m644 $src/fonts/*.ttf $out/share/fonts/truetype/
> +    runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm644 fonts/*.ttf -t $out/share/fonts/truetype/
    runHook postInstall
  '';
```
1. After unpacking, the CWD is the root of the source, copied into the sandbox. Use relative paths
2. `install -D FILE [FILE ...] -t DIR` both creates directories and installs the file
