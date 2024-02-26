From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Mon, 26 Feb 2024 03:39:35 +0000
Message-ID: <290731.rc1502010098@nixpkgs.nixlore.dev>
In-Reply-To: <290731.patch.046ea1a290d2@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev> <290731.patch.046ea1a290d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#discussion_r1502010098
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -24,13 +88,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -})
> +meta = with lib; {
> +  description = "Rust-based terminal";
> +  homepage = "https://www.warp.dev";
> +  license = licenses.unfree;
> +  sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  maintainers = with maintainers; [ emilytrau Enzime ];
> +  platforms = [ darwin "x86_64-linux" ];

```
platforms = platforms.darwin ++ [ "x86_64-linux" ];
```
 I guess
