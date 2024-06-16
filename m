From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sylk: rename to sylk
Date: Sun, 16 Jun 2024 23:31:39 +0000
Message-ID: <320306.rc1642009461@nixpkgs.nixlore.dev>
In-Reply-To: <320306.patch.ff50bb47f5e3@nixpkgs.nixlore.dev>
References: <320306@nixpkgs.nixlore.dev> <320306.patch.ff50bb47f5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320306#discussion_r1642009461
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
> @@ -17,12 +13,13 @@ appimageTools.wrapType2 rec {
> [...]
> -    license = licenses.agpl3Plus;
> -    maintainers = with maintainers; [ zimbatm ];
> -    platforms = [ "i386-linux" "x86_64-linux" ];
> +    license = lib.licenses.agpl3Plus;
>      mainProgram = "Sylk";
> +    maintainers = with lib.maintainers; [ zimbatm ];
> +    platforms = [ "i386-linux" "x86_64-linux" ];
> +    sourceProvenance = lib.sourceTypes.binaryNativeCode;

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
