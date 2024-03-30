From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.9.0-beta
Date: Sat, 30 Mar 2024 00:26:41 +0000
Message-ID: <299099.rc1544974942@nixpkgs.nixlore.dev>
In-Reply-To: <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
References: <299099@nixpkgs.nixlore.dev> <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299099#discussion_r1544974942
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = lib.strings.toLower ghReleaseVersion;
> +  meta = with lib; {
> +    license = licenses.mit;
> +    mainProgram = "aerospace";
> +    homepage = "https://github.com/nikitabobko/AeroSpace";
> +    description = "an i3-like tiling window manager for macOS";
> +    platforms = [ "aarch64-darwin" ];
> +    maintainers = with maintainers; [ t-monaghan ];

```suggestion
    maintainers = with maintainers; [ t-monaghan ];
    sourceProvenance = lib.sourceTypes.binaryNativeCode;
```
when using prebuilt binaries you must set the metadata that says as much

<https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance>
