From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: enable aarch64-linux support
Date: Thu, 25 Jul 2024 18:04:54 +0000
Message-ID: <328679.rc1691911933@nixpkgs.nixlore.dev>
In-Reply-To: <328679.rc1686609019@nixpkgs.nixlore.dev>
References: <328679@nixpkgs.nixlore.dev> <328679.rc1686609019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328679#discussion_r1691911933
X-GitHub-Login: hatch01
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

the throw was returning this issue:
```console
 error: attempt to call something which is not a function but a set

       at /home/eymeric/tmp/nixpkgs2/pkgs/servers/onlyoffice-documentserver/default.nix:20:21:

           19|
           20|     src = fetchurl ({
             |                     ^
           21|       "aarch64-linux" = {
```
so I just removed it because I think not throwing would do the same thing because fetchurl will throw because we give him a string and not a set
