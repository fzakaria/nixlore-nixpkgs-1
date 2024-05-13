From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Mon, 13 May 2024 20:54:10 +0000
Message-ID: <310859.rc1599070265@nixpkgs.nixlore.dev>
In-Reply-To: <310859.rc1599000493@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.rc1599000493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1599070265
X-GitHub-Login: jnsgruk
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

Okay so I've always done this. Your comment made me read some more, and indeed it seems like `FOO=$(bar)` is functionally equivalent to `FOO="$(bar)"`, but indeed for consistency I'm in favour. Not blocking, though.
