From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 02 Jun 2024 17:49:11 +0000
Message-ID: <298944.rc1623617564@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1623617564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
> @@ -0,0 +1,134 @@
> [...]
> +            then "ubuntu-22.04"
> +            else suffix;
> +
> +  libvpx_1_12 = libvpx.overrideAttrs (finalAttrs: previousAttrs: {
> +    version = "1.12.0";
> +    src = fetchFromGitHub {
> +      owner = "webmproject";
> +      repo = previousAttrs.pname;

```suggestion
      repo = "libvpx";
```
If the package is using finalAttrs, then the usage is wrong
