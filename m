From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 15:44:34 +0000
Message-ID: <386857.rc2081962549@nixpkgs.nixlore.dev>
In-Reply-To: <386857.rc2081443809@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev> <386857.rc2081443809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#discussion_r2081962549
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/wine-inherit-env.patch b/pkgs/by-name/bs/bs-manager/wine-inherit-env.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 5f72609..c842fda 100644
> +--- a/src/main/services/mods/bs-mods-manager.service.ts
> ++++ b/src/main/services/mods/bs-mods-manager.service.ts
> +@@ -174,6 +174,7 @@ export class BsModsManagerService {
> +                 throw new CustomError("Could not find BSManager WINEPREFIX path", "no-wineprefix");
> +             }
> +             env.WINEPREFIX = winePrefix;
> ++            Object.assign(env, process.env);

I believe I did this because PATH wasn't being inherited, so when trying system wine bash would just spit out `"wine": command not found` or something of the sort. It seems this can be dropped when using steam-run.
