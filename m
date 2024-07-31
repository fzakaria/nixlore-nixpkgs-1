From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Wed, 31 Jul 2024 12:36:05 +0000
Message-ID: <310201.rc1698435941@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1698435941
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,82 @@
> [...]
> +      sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
> +    };
> +    darwin-x86_64 = fetchurl {
> +      url =
> +        "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}.dmg";
> +      sha256 = "sha256-rgJUA+Rs3v/wE80MO4jY7cWhg6dtqmPLYsfGKQBTN6U=";
> +    };
> +    darwin-aarch64 = fetchurl {

Use of common platform values also available in `stdenv.system` as keys in `sources` can simplify setting `src` below:
```suggestion
  sources = rec {
    x86_64-linux = fetchurl {
      url =
        "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
      sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
    };
    aarch64-linux = x86_64-linux;
    x86_64-darwin = fetchurl {
      url =
        "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}.dmg";
      sha256 = "sha256-rgJUA+Rs3v/wE80MO4jY7cWhg6dtqmPLYsfGKQBTN6U=";
    };
    aarch64-darwin = fetchurl {
```
