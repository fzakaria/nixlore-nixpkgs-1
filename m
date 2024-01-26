From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 19:52:21 +0000
Message-ID: <283874.rc1468085594@nixpkgs.nixlore.dev>
In-Reply-To: <283874.r1846447057@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev> <283874.r1846447057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1468085594
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -146,7 +170,12 @@ stdenv.mkDerivation rec {
>      categories = [ "Network" "WebBrowser" "Security" ];
>    })];
>  
> -  buildPhase = ''
> +  buildPhase = if stdenv.isDarwin then ''
> +    # Mullvad Browser.dmg is APFS
> +    # undmg only supports HFS
> +    # Therefore, use 7zip

```suggestion
    # undmg does not support APFS
```
