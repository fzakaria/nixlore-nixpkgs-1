From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluemap: 3.21 -> 5.4
Date: Sun, 04 Aug 2024 23:57:49 +0000
Message-ID: <332245.rc1703421250@nixpkgs.nixlore.dev>
In-Reply-To: <332245.patch.32f34d13c2ed@nixpkgs.nixlore.dev>
References: <332245@nixpkgs.nixlore.dev> <332245.patch.32f34d13c2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332245#discussion_r1703421250
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/bluemap.nix b/nixos/modules/services/web-servers/bluemap.nix
> @@ -293,8 +297,8 @@ in {
>        "${cfg.host}" = {
>          root = config.services.bluemap.webRoot;
>          locations = {
> -          "~* ^/maps/[^/]*/tiles/[^/]*.json$".extraConfig = ''
> -            error_page 404 =200 /assets/emptyTile.json;
> +          "~* ^/maps/[^/]*/tiles/[^/]*.prbm$".extraConfig = ''
> +            error_page 404 =200 /assets/emptyTile.prbm;

The docs say these should also just return a 204 (instead of a special empty tile) https://bluemap.bluecolored.de/wiki/webserver/ExternalWebserversFile.html

So we only need

```
"~* ^/maps/[^/]*/tiles/".extraConfig = ''
  error_page 404 = @empty;
'';
"@empty".return = "204";
```

Doing 204 directly doesn't seem to work, as it then redirects to a path named 204, so this "@" named location thing needs to be used .
