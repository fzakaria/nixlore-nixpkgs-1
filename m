From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: enable aarch64-linux support
Date: Sat, 14 Sep 2024 18:23:47 +0000
Message-ID: <328679.rc1759786499@nixpkgs.nixlore.dev>
In-Reply-To: <328679.patch.2608b3990cc7@nixpkgs.nixlore.dev>
References: <328679@nixpkgs.nixlore.dev> <328679.patch.2608b3990cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328679#discussion_r1759786499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -17,10 +17,16 @@ let
> [...]
> +        url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_arm64.deb";
> +        sha256 = "sha256-j16LrYDq/7kuJWAmCb8BTJ6S9LyJ092cwRemDic7EOs=";
> +      };
> +      "x86_64-linux" = {
> +        url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_amd64.deb";
> +        sha256 = "sha256-191PYpxs/TbVXoBPHvuyTp81ZMtw1YaFznY1hUSbh+0=";
> +      };
> +    }.${stdenv.hostPlatform.system} or (throw "unsupported platform"));

```suggestion
    }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}"));
```
