From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Tue, 14 May 2024 04:35:10 +0000
Message-ID: <310859.rc1599367019@nixpkgs.nixlore.dev>
In-Reply-To: <310859.rc1599000493@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.rc1599000493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1599367019
X-GitHub-Login: JohnRTitor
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

I agree with Jon that we should quote these variables, else bash might not consider them as a single string value and split the words into an array.

And we are doing that in line 151 and 152.

https://github.com/NixOS/nixpkgs/blob/d95e9bf3a61395f00b18379d9fb6388d3e6645f9/pkgs/by-name/go/google-chrome/package.nix#L152

Double quoting them again is not a good idea IMO, although, we can double quote only during variable assignment and then just use `$version` when we need it instead of again wrapping like `"$version"`
