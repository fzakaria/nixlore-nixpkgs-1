From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: enable aarch64-linux support
Date: Mon, 22 Jul 2024 14:01:51 +0000
Message-ID: <328679.rc1686609019@nixpkgs.nixlore.dev>
In-Reply-To: <328679.patch.2608b3990cc7@nixpkgs.nixlore.dev>
References: <328679@nixpkgs.nixlore.dev> <328679.patch.2608b3990cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328679#discussion_r1686609019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -17,11 +17,22 @@ let
> [...]
> +      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}/onlyoffice-documentserver_arm64.deb";
> +      sha256 = "sha256-j16LrYDq/7kuJWAmCb8BTJ6S9LyJ092cwRemDic7EOs=";
> +    };
> +    in fetchurl (if stdenv.hostPlatform.isAarch64
> +      then onlyoffice-documentserver-arm64
> +      else if stdenv.hostPlatform.isx86_64
> +      then onlyoffice-documentserver-amd64
> +      else throw "unsupported platform");

```suggestion
    src = fetchurl ({
      "aarch64-linux" = {
        url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_arm64.deb";
        sha256 = "sha256-j16LrYDq/7kuJWAmCb8BTJ6S9LyJ092cwRemDic7EOs=";
      };
      "x86_64-linux" = {
        url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_amd64.deb";
        sha256 = "sha256-191PYpxs/TbVXoBPHvuyTp81ZMtw1YaFznY1hUSbh+0=";
      }
    }.${stdenv.hostPlatform.system} or throw "unsupported platform");
```

I don't think we need the extra concatStringsSep anymore. All versions are now 3 digits.
