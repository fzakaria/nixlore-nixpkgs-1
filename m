From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Mon, 13 May 2024 16:17:24 +0000
Message-ID: <310859.rc1598733278@nixpkgs.nixlore.dev>
In-Reply-To: <310859.patch.d95e9bf3a613@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.patch.d95e9bf3a613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1598733278
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -142,6 +142,18 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  passthru = {
> +    updateScript = writeScript "update-google-chrome.sh" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl jq common-updater-scripts
> +      res="$(curl -sL \
> +        'https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/all/versions/all/releases')"

That url is a bad idea, because it contains stable, beta and dev releases.

I guess you copied it from chromium's update.py, but there is a historic reason why we use it that does not apply here.

I'd highly recommend using 
```suggestion
        'https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases')"
```
instead.
