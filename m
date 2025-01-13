From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 20:38:18 +0000
Message-ID: <373536.rc1913778529@nixpkgs.nixlore.dev>
In-Reply-To: <373536.rc1913760055@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev> <373536.rc1913760055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#discussion_r1913778529
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -10,20 +10,32 @@ let
> [...]
> -  src = appimageTools.wrapType2 { inherit version pname src; };
> +  supportedPlatforms = [
> +    "x86_64-linux"
> +    "aarch64-linux"
> +  ];
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  src = sources.${stdenvNoCC.hostPlatform.system};

Unfortunately, cursor's package urls are irregular. Compare linux vs. Darwin:
```sh
  sources = {
    x86_64-linux = fetchurl {
      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-x86_64.AppImage";
      hash = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
    };
    aarch64-linux = fetchurl {
      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-arm64.AppImage";
      hash = "sha256-mxq7tQJfDccE0QsZDZbaFUKO0Xc141N00ntX3oEYRcc=";
    };
    x86_64-darwin = fetchurl {
      url = "https://download.todesktop.com/230313mzl4w4u92/Cursor%200.44.11%20-%20Build%20250103fqxdt5u9z-x64.dmg";
      hash = "sha256-JKPClcUD2W3KWRlRTomDF4FOOA1DDw3iAQ+IH7yan+E=";
    };
    aarch64-darwin = fetchurl {
      url = "https://download.todesktop.com/230313mzl4w4u92/Cursor%200.44.11%20-%20Build%20250103fqxdt5u9z-arm64.dmg";
      hash = "sha256-0HDnRYfy+jKJy5dvaulQczAoFqYmGGWcdhIkaFZqEPA=";
    };
  };
```

which is where we're going, see #373494. This disallows the optimizations you're suggesting.

I'm setting it up this way to facilitate the work of a first-time contributor in adding Darwin support.
