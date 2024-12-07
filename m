From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediagoblin: fix gmg argument parsing and media reprocessing
Date: Sat, 07 Dec 2024 13:23:16 +0000
Message-ID: <362655.rc1874415794@nixpkgs.nixlore.dev>
In-Reply-To: <362655.patch.81d2a488e6f8@nixpkgs.nixlore.dev>
References: <362655@nixpkgs.nixlore.dev> <362655.patch.81d2a488e6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362655#discussion_r1874415794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
> @@ -189,7 +199,7 @@ in
>          if [[ "$USER" != mediagoblin ]]; then
>           sudo='exec /run/wrappers/bin/sudo -u mediagoblin'
>          fi
> -        $sudo sh -c "cd /var/lib/mediagoblin; env GI_TYPELIB_PATH=${GI_TYPELIB_PATH} ${lib.getExe' finalPackage "gmg"} $@"
> +        $sudo sh -c "cd /var/lib/mediagoblin; env GI_TYPELIB_PATH=${GI_TYPELIB_PATH} GST_PLUGIN_PATH=${GST_PLUGIN_PATH} PATH=$PATH:${lib.makeBinPath path} ${lib.getExe' finalPackage "gmg"} $(printf -- '%s ' "$@")"

This should probably be using $* instead
