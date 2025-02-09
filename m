From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Sun, 09 Feb 2025 16:46:01 +0000
Message-ID: <380398.rc1948147263@nixpkgs.nixlore.dev>
In-Reply-To: <380398.rc1948134465@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.rc1948134465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r1948147263
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dove/package.nix b/pkgs/by-name/do/dove/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://codeberg.org/celenity/Dove/raw/tag/${finalAttrs.version}/archives/dove.zip";
> +    hash = "sha256-tAIWO/I9k/TE4jyGS3vHsehZFszJp03ay/tcK+PVnLI=";
> +    stripRoot = false;
> +    # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
> +    postFetch = ''
> +      sed -i '/general.config.filename/d' $out/dove.cfg $out/prefs/dove.js

it's here: https://codeberg.org/celenity/Dove/src/commit/fe9dd115f7811aadc6a8135621c621a3c4e10cdc/prefs/dove.js#L2928 and here: https://codeberg.org/celenity/Dove/src/commit/fe9dd115f7811aadc6a8135621c621a3c4e10cdc/dove.cfg#L2928
