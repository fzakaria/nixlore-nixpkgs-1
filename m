From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 04:34:55 +0000
Message-ID: <373494.rc1919539868@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1919539868
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -102,8 +144,11 @@ stdenvNoCC.mkDerivation {
> [...]
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    maintainers = with lib.maintainers; [ sarahec ];
> -    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [
> +      sarahec
> +      aspauldingcode
> +    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = supportedPlatforms;
```

Since we have an explicit list, let's use it.
