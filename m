From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Tue, 14 May 2024 11:44:56 +0000
Message-ID: <310859.rc1599877790@nixpkgs.nixlore.dev>
In-Reply-To: <310859.rc1599000493@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.rc1599000493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1599877790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -142,6 +142,17 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  passthru = {
> +    updateScript = writeScript "update-google-chrome.sh" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl jq common-updater-scripts
> +      url="https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases"
> +      response=$(curl --silent $url)

Even more important ``set -eou pipefail`` is missing and the curl is not told to fail with --fail, so it could be that the script ends up with an empty string as version.
