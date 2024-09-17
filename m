From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 17 Sep 2024 11:29:50 +0000
Message-ID: <298944.rc1763071596@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1763071596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
> @@ -0,0 +1,39 @@
> [...]
> +  suffix' =
> +    if lib.hasPrefix "linux" suffix then "ubuntu-22.04" + (lib.removePrefix "linux" suffix) else suffix;
> +in
> +stdenv.mkDerivation {
> +  name = "firefox";
> +  src = fetchzip {
> +    url = "https://playwright.azureedge.net/builds/firefox/${revision}/firefox-${suffix'}.zip";
> +    sha256 =

```suggestion
    hash =
```
