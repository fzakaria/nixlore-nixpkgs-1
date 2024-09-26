From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edex-ui: init to 2.2.8
Date: Thu, 26 Sep 2024 13:55:25 +0000
Message-ID: <344553.rc1777130280@nixpkgs.nixlore.dev>
In-Reply-To: <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
References: <344553@nixpkgs.nixlore.dev> <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344553#discussion_r1777130280
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edex-ui/package.nix b/pkgs/by-name/ed/edex-ui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/GitSquared/edex-ui/releases/download/v${version}/${name}-${platform}.AppImage";
> +    hash = "sha256-yPKM1yHKAyygwZYLdWyj5k3EQaZDwy6vu3nGc7QC1oE=";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;

```suggestion
appimageTools.wrapType2 rec {
  pname = "edex-ui";
  name =  "eDEX-UI";
  version = "2.2.8";
  platform = "Linux-x86_64";
  src = fetchurl {
    url = "https://github.com/GitSquared/edex-ui/releases/download/v${version}/${name}-${platform}.AppImage";
    hash = "sha256-yPKM1yHKAyygwZYLdWyj5k3EQaZDwy6vu3nGc7QC1oE=";
  };
  appimageContents = appimageTools.extractType2 { inherit pname version src; };
```
