From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Mon, 13 May 2024 20:15:42 +0000
Message-ID: <310859.rc1599032611@nixpkgs.nixlore.dev>
In-Reply-To: <310859.rc1599000493@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.rc1599000493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1599032611
X-GitHub-Login: emilylange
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

Is there a particular reason why you want to quote a command substitution in a variable assignment in bash?

For consistency?

Genuinely curious.
