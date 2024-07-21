From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: enable aarch64-linux support
Date: Sun, 21 Jul 2024 19:45:33 +0000
Message-ID: <328679.rc1685801475@nixpkgs.nixlore.dev>
In-Reply-To: <328679.patch.2608b3990cc7@nixpkgs.nixlore.dev>
References: <328679@nixpkgs.nixlore.dev> <328679.patch.2608b3990cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328679#discussion_r1685801475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -18,8 +18,10 @@ let
> [...]
>      src = fetchurl {
> -      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}/onlyoffice-documentserver_amd64.deb";
> -      sha256 = "sha256-191PYpxs/TbVXoBPHvuyTp81ZMtw1YaFznY1hUSbh+0=";
> +      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}/onlyoffice-documentserver_${if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64"}.deb";
> +      sha256 = if stdenv.hostPlatform.isAarch64
> +                  then "sha256-j16LrYDq/7kuJWAmCb8BTJ6S9LyJ092cwRemDic7EOs="
> +                  else "sha256-191PYpxs/TbVXoBPHvuyTp81ZMtw1YaFznY1hUSbh+0=";
>      };

We should turn this into an attrset and throw if no entry matches.
