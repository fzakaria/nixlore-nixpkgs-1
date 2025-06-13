From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: 6.5.9 -> 6.7.0
Date: Fri, 13 Jun 2025 05:09:57 +0000
Message-ID: <414696.rc2144216356@nixpkgs.nixlore.dev>
In-Reply-To: <414696.patch.749f29911a93@nixpkgs.nixlore.dev>
References: <414696@nixpkgs.nixlore.dev> <414696.patch.749f29911a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414696#discussion_r2144216356
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpgtk/package.nix b/pkgs/by-name/wp/wpgtk/package.nix
> @@ -55,9 +59,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>      '';
>      homepage = "https://github.com/deviantfero/wpgtk";
> -    license = licenses.gpl2Only;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [

A minor nitpick would be that it would be ideal if refactoring like this was split from version upgrades, since it's not nescesarry to advance the version. But that's in no way blocking of course!
