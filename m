From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyman: init at 3.1.0
Date: Mon, 09 Jun 2025 10:06:35 +0000
Message-ID: <415135.rc2135444048@nixpkgs.nixlore.dev>
In-Reply-To: <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
References: <415135@nixpkgs.nixlore.dev> <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415135#discussion_r2135444048
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchurl {
> +    name = "${pname}-${version}.AppImage";
> +    url = "https://download.proxyman.com/linux/${version}/build/Proxyman-${version}.AppImage";
> +    hash = "sha256-vS0cijabjTPonJkT5eMfamKbMfgsJV8SlDK1QbnR/Pg=";
> +  };
> +
> +  appimageContents = (appimageTools.extract { inherit pname version src; }).overrideAttrs (oA: {

Oh wow that is much easier / cleaner than what I did.
