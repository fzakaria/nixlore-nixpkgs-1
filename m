From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Mon, 04 Nov 2024 11:24:29 +0000
Message-ID: <349469.rc1827579201@nixpkgs.nixlore.dev>
In-Reply-To: <349469.rc1821108009@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.rc1821108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1827579201
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -30,18 +30,38 @@ replace_sha() {
> [...]
>  
>  update_browser() {
>      name="$1"
> -    suffix="$2"
> -    arm64_suffix="${3:-$2-arm64}"
> +    platform="$2"
> +    stripRoot="false"
> +    if [ "$platform" = "darwin" ]; then

> The current, impure playwright install probably handles revisionOverrides correctly, i.e. downloads a different binary on older macos releases.

Only if nixpkgs binary cache is not used, otherwise browser build for os from nix build machine will be downloaded. 

For now revision overrides really used only for webkit on eol macos versions 
```
    "webkit": {
      "revision": "2083",
      "revisionOverrides": {
        "mac10.14": "1446",
        "mac10.15": "1616",
        "mac11": "1816",
        "mac11-arm64": "1816",
        "mac12": "2009",
        "mac12-arm64": "2009"
      },
      "browserVersion": "18.0"
    },
```

In this pr browser build for macos-14 is used that's why I said that implementing support in the pr won't make any difference. For now I don't even know how to make builds for different macos versions in nix, so supporting overrides for something that can't be built in nixpkgs doesn't make much sense to me.

If you think we should make this deriviation depend on host machine macos version (and know how to implement this) then please let me know, I may consider adding support for this along with revisionOverrides.
