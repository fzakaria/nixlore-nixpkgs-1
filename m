From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 13 Apr 2025 06:59:06 +0000
Message-ID: <309327.rc2041061683@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2041061683
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  lua_cpath =
> +    with luajitPackages;
> +    lib.concatMapStringsSep ";" getLuaCPath [
> +      (buildLuarocksPackage {
> +        pname = "lsqlite3";
> +        version = "0.9.6-1";
> +        src = fetchzip {
> +          url = "http://lua.sqlite.org/index.cgi/zip/lsqlite3_v096.zip";

This link is no longer valid. The new link is `http://lua.sqlite.org/home/zip/lsqlite3_v096.zip` (the download link on the site also adds `?uuid=v0.9.6`, but it doesn't seem necessary?).\
It seems that sitewide, they changed `index.cgi` to `home` in all paths, so this should probs be updated to fix building.
