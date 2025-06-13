From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: add desktop file
Date: Fri, 13 Jun 2025 09:47:58 +0000
Message-ID: <416364.rc2144648942@nixpkgs.nixlore.dev>
In-Reply-To: <416364.patch.df2b8f45c318@nixpkgs.nixlore.dev>
References: <416364@nixpkgs.nixlore.dev> <416364.patch.df2b8f45c318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416364#discussion_r2144648942
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
> @@ -70,6 +73,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Breath of the Wild Mod Manager";
> +      exec = "ukmm";
> +      icon = "ukmm";
> +      desktopName = "UKMM";
> +      categories = [
> +        "Game"

I would suggest adding

```suggestion
        "Game"
        "Utility"
```

or only "Utility" as it's a tool rather than the game itself. But if it launches the game too, "Game" should also be okay

See https://specifications.freedesktop.org/menu-spec/0.92/category-registry.html
