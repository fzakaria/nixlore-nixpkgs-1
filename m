From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Wed, 19 Jun 2024 21:01:37 +0000
Message-ID: <298641.c2179452013@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2179452013
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch ro enable v1 UI if disabled CloudUI:
> 
> ```diff
> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> index 7fae2c9c8247..9ddba232de19 100644
> --- a/pkgs/tools/system/netdata/default.nix
> +++ b/pkgs/tools/system/netdata/default.nix
> @@ -113,6 +113,10 @@ stdenv.mkDerivation rec {
>        mv $out/libexec/netdata/plugins.d/network-viewer.plugin \
>           $out/libexec/netdata/plugins.d/network-viewer.plugin.org
>      ''}
> +    ${lib.optionalString (!withCloudUi) ''
> +      rm -rf $out/share/netdata/web/index.html
> +      cp $out/share/netdata/web/v1/index.html $out/share/netdata/web/index.html
> +    ''}
>    '';
> ```

Done.
