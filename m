From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-launcher: init at 9.9.10132
Date: Fri, 13 Dec 2024 23:31:56 +0000
Message-ID: <365034.rc1884648646@nixpkgs.nixlore.dev>
In-Reply-To: <365034.r2503386461@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev> <365034.r2503386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034#discussion_r1884648646
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-pc/package.nix b/pkgs/by-name/sh/shadow-pc/package.nix
> @@ -0,0 +1,43 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "shadow-launcher";
> +  version = "9.9.10132";
> +  src = fetchurl {
> +    url = "https://update.shadow.tech/launcher/prod/linux/ubuntu_18.04/ShadowPC.AppImage";

Do they offer versioned URLs? This looks like a URL that will change over time. When that happens the hash will break and it will be unusable. If they update multiple times a year, then it is likely to be broken most the time in the stable `nixpkgs` release
