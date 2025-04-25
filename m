From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: fix post extract commands and prevent updates
Date: Fri, 25 Apr 2025 06:47:28 +0000
Message-ID: <401415.rc2059657037@nixpkgs.nixlore.dev>
In-Reply-To: <401415.rc2059325123@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev> <401415.rc2059325123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415#discussion_r2059657037
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -15,19 +15,27 @@ let
> [...]
> +      # prevent updates
> +      sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
> +    '';
>    };
>  in
> -appimageTools.wrapType2 {
> -  inherit pname version src;
> +appimageTools.wrapAppImage {

Another option would be to avoid using nix-update in the update script, since it's not that difficult to replace version and hash by other means. See for example https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/tr/trilium-next-desktop/update.sh
