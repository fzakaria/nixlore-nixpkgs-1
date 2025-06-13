From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: add desktop file
Date: Fri, 13 Jun 2025 14:29:23 +0000
Message-ID: <416364.rc2145223762@nixpkgs.nixlore.dev>
In-Reply-To: <416364.rc2144648942@nixpkgs.nixlore.dev>
References: <416364@nixpkgs.nixlore.dev> <416364.rc2144648942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416364#discussion_r2145223762
X-GitHub-Login: kira-bruneau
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

It also looks like ukmm will install a desktop file to `~/.local/share/applications/ukmm.desktop` with Settings > General > Register 1-Click Handler.

I think our desktop file should match the behaviour of the generated one, specifically by handling links from Game Banana:
```nix
exec = "ukmm %u";
mimeTypes = [ "x-scheme-handler/bcml" ];
```

https://github.com/NiceneNerd/UKMM/blob/90678f93455f1bf6f0a22bf5704c852d942d59a1/src/gui/tasks/handlers.rs#L32-L41
