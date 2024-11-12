From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Tue, 12 Nov 2024 12:37:37 +0000
Message-ID: <350177.rc1838031194@nixpkgs.nixlore.dev>
In-Reply-To: <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1838031194
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "daggerfall-unity";
> +      desktopName = "Daggerfall Unity";
> +      comment = finalAttrs.meta.description;
> +      icon = "UnityPlayer";
> +      exec = "DaggerfallUnity.x86_64";

@SuperSandro2000 would it ever make sense to use `finalAttrs.meta.mainProgram` for the desktop entry's exe?

To me, `meta.mainProgram` (as used by things like `lib.getExe`) should also relate to the exe used by the desktop entry.

If `mainProgram` is changed, it would make sense _to me_ for the desktop entry to be kept in sync :thinking:
