From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove recommendedZstdSettings, add experimental option
Date: Thu, 13 Feb 2025 14:45:42 +0000
Message-ID: <381678.rc1954636425@nixpkgs.nixlore.dev>
In-Reply-To: <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
References: <381678@nixpkgs.nixlore.dev> <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381678#discussion_r1954636425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1119,6 +1119,12 @@ in
>      (mkRenamedOptionModule [ "services" "nginx" "proxyCache" "keysZoneSize" ] [ "services" "nginx" "proxyCachePath" "" "keysZoneSize" ])
>      (mkRenamedOptionModule [ "services" "nginx" "proxyCache" "keysZoneName" ] [ "services" "nginx" "proxyCachePath" "" "keysZoneName" ])
>      (mkRenamedOptionModule [ "services" "nginx" "proxyCache" "enable" ] [ "services" "nginx" "proxyCachePath" "" "enable" ])
> +    (mkRemovedOptionModule [ "services" "nginx" "recommendedZstdSettings" ] ''
> +      The Nginx zstd module has known bugs and is not maintained well. We cannot
> +      recommend using it. You may enable `services.nginx.experimentalZstdSettings`
> +      instead which adds the same configuration as the removed option at your own
> +      risk.

```suggestion
      The zstd module for Nginx has known bugs and is not maintained well.
      It is not generally recommend to use it. You may enable anyway by setting `services.nginx.experimentalZstdSettings`
      which adds the same configuration as the removed option back.
```
