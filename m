From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Tue, 06 Aug 2024 15:13:08 +0000
Message-ID: <332733.rc1705717052@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1705717052
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -34,18 +36,25 @@ stdenv.mkDerivation rec {
> [...]
> +    ];
> +    maintainers = with lib.maintainers; [
> +      jedsek
> +      kashw2
> +    ];
>      platforms = [ "x86_64-linux" ];
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
Singleton lists don't need `with`, otherwise, LGTM.
