From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Fri, 23 Feb 2024 01:03:01 +0000
Message-ID: <290731.rc1500119941@nixpkgs.nixlore.dev>
In-Reply-To: <290731.patch.046ea1a290d2@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev> <290731.patch.046ea1a290d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#discussion_r1500119941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -2,11 +2,24 @@
> [...]
> +let
> +pname = "warp-terminal";
> +version = "0.2023.12.05.08.02.stable_00";
> +
> +linux = appimageTools.wrapType2 {
> +  inherit pname version;
> +  src = fetchurl {
> +    url = "https://app.warp.dev/download?package=appimage";

web.archive.org can help with that

```suggestion
    url = "https://web.archive.org/web/20240223005144/https://releases.warp.dev/stable/v0.2024.02.20.08.01.stable_01/Warp-x86_64.AppImage";
```

Oh? see, now we have a stable URL 😂 

```suggestion
    url = "https://releases.warp.dev/stable/v${version}/Warp-x86_64.AppImage";
```
