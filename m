From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 01 Jun 2024 02:09:51 +0000
Message-ID: <270372.rc1623094071@nixpkgs.nixlore.dev>
In-Reply-To: <270372.r2091924326@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.r2091924326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1623094071
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  meta = with lib; {
> +    description = "Game mod installer, creator and manager";
> +    mainProgram = "NexusMods.App";
> +    homepage = "https://github.com/Nexus-Mods/NexusMods.App";
> +    changelog = "https://github.com/Nexus-Mods/NexusMods.App/releases/tag/${src.rev}";
> +    license = with licenses; [ gpl3 ];
> +    maintainers = with maintainers; [ l0b0 ];
> +    platforms = platforms.linux;

```suggestion
    license = with lib.licenses; [ gpl3 ];
    maintainers = with lib.maintainers; [ l0b0 ];
    platforms = lib.platforms.linux;
```

also `gpl3` is a deprecated identifier, please use `gpl3Only` or `gpl3Plus` in accordance with upstream
