From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airgorah: init at 0.7.3
Date: Mon, 09 Sep 2024 18:55:49 +0000
Message-ID: <340720.rc1750768147@nixpkgs.nixlore.dev>
In-Reply-To: <340720.patch.12d52cd3e0be@nixpkgs.nixlore.dev>
References: <340720@nixpkgs.nixlore.dev> <340720.patch.12d52cd3e0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340720#discussion_r1750768147
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  dessktopItems = [
> +    (makeDesktopItem {
> +      name = "airgorah";
> +      comment = "A WiFi auditing software that can perform deauth attacks and passwords cracking";
> +      desktopName = "airgorah";
> +      exec = "pkexec airgorah";
> +      icon = "${src}/icons/app_icon.png";

`src` contains the entire source code this will unnecessarily include the source code when fetching this package from the cache.

Any other store path is also not recommended, because some desktop environments like to copy these `.desktop` files to another location, that's no longer in the nix store, so the file might become unusable when the app gets an update and the old app gets GC'd.

The proper way to do this is to copy the `app_icon.png` file to `$out/share/icons/hicolor/1024x1024/apps/airgorah.png` or to `$out/share/pixmaps/airgorah.png` and specify `icon = "airgorah";`.

```suggestion
      icon = "airgorah";
```
