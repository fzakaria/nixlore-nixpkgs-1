From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.12.1 -> 0.13.1
Date: Mon, 05 Feb 2024 22:55:49 +0000
Message-ID: <286287.rc1479025842@nixpkgs.nixlore.dev>
In-Reply-To: <286287.patch.250078ceba19@nixpkgs.nixlore.dev>
References: <286287@nixpkgs.nixlore.dev> <286287.patch.250078ceba19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286287#discussion_r1479025842
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -125,39 +125,71 @@ in
> [...]
> +          "127.0.0.1:8082" = { };
>          };
>          frigate-go2rtc.servers = {
> -          "127.0.0.1:1984" = {};
> +          "127.0.0.1:1984" = { };
>          };
>        };
> +      proxyCachePath."frigate" = {

```suggestion
      proxyCachePath."frigate" = {
        enable = true;
```

But I think it should be default enabled in the nginx module. Feels weird to have to enable subsections of a config.
