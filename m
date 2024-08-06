From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Tue, 06 Aug 2024 14:39:07 +0000
Message-ID: <332733.rc1705661914@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1705661914
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -34,16 +36,23 @@ stdenv.mkDerivation rec {
> [...]
> +    ];
> +    maintainers = with maintainers; [
> +      jedsek
> +      kashw2
> +    ];
>      platforms = [ "x86_64-linux" ];
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      mainProgram = "bilibili";

```suggestion
meta = {
    description = "Electron-based bilibili desktop client";
    homepage = "https://github.com/msojocs/bilibili-linux";
    license = with lib.licenses; [
      unfree
      mit
    ];
    maintainers = with lib.maintainers; [
      jedsek
      kashw2
    ];
    mainProgram = "bilibili";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
Since you're already formatting, might as well correct the attribute order and reduce the usage of `with`.
