From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add update script to packages maintained by johnrtitor
Date: Mon, 13 May 2024 16:26:16 +0000
Message-ID: <310859.rc1598743432@nixpkgs.nixlore.dev>
In-Reply-To: <310859.patch.d95e9bf3a613@nixpkgs.nixlore.dev>
References: <310859@nixpkgs.nixlore.dev> <310859.patch.d95e9bf3a613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310859#discussion_r1598743432
X-GitHub-Login: emilylange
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

And it looks like you simply copied this from `bcachefs-tools`.

How about something like
```suggestion
      res=$(curl -sL https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases)
      version=$(jq '.releases[0].version' --raw-output <<< "$res")
      update-source-version ${finalAttrs.pname} "$version" --ignore-same-hash
```
or even
```suggestion
      url="https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases"
      response=$(curl --silent $url)
      version=$(jq ".releases[0].version" --raw-output <<< "$response")
      update-source-version ${finalAttrs.pname} "$version" --ignore-same-hash
```
Using the first entry from the release API for Linux is, unlike for Windows and Darwin, good enough.
Windows and Darwin use partial rollouts and such, which would need either some slightly more complex logic or `?filter=fraction>=0.5`.

See https://developer.chrome.com/docs/web-platform/versionhistory/examples
