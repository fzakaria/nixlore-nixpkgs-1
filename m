From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Fri, 06 Dec 2024 06:17:58 +0000
Message-ID: <337548.rc1872659854@nixpkgs.nixlore.dev>
In-Reply-To: <337548@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1872659854
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asset-ripper/package.nix b/pkgs/by-name/as/asset-ripper/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = {
> +    description = "Tool for extracting assets from Unity serialized files and asset bundles";
> +    homepage = "https://github.com/AssetRipper/AssetRipper";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "AssetRipper.GUI.Free";
> +    maintainers = with lib.maintainers; [ diadatp ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryNativeCode # library fetched by NuGet
    ];
```
