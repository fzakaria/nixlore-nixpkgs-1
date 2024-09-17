From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 17 Sep 2024 11:29:18 +0000
Message-ID: <298944.rc1763070987@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1763070987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -209,37 +220,37 @@ let
> [...]
>      let
> -      fontconfig = makeFontsConf { fontDirectories = [ ]; };
> +      browsers =
> +        lib.optionals withChromium [ "chromium" ]
> +        ++ lib.optionals withFirefox [ "firefox" ]
> +        ++ lib.optionals withWebkit [ "webkit" ]
> +        ++ lib.optionals withFfmpeg [ "ffmpeg" ];
> +      throwSystem = throw "Unsupported system: ${system}";

```suggestion
```
We can reuse the one in line 20 I think
