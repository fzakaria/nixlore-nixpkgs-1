From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Mon, 13 May 2024 17:15:35 +0000
Message-ID: <310859.rc1598800774@nixpkgs.nixlore.dev>
In-Reply-To: <310859.rc1598743432@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.rc1598743432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1598800774
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -142,6 +142,18 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +    updateScript = writeScript "update-google-chrome.sh" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl jq common-updater-scripts
> +      res="$(curl -sL \
> +        'https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/all/versions/all/releases')"
> +
> +      version="$(echo $res | jq '.releases[0].version' --raw-output)"
> +      update-source-version ${finalAttrs.pname} "$version" --ignore-same-hash

Chose the second one because it looks cleaner. Tested and works perfectly!
