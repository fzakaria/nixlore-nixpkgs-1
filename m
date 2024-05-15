From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 124.0.6367.201 -> 125.0.6422.60
Date: Wed, 15 May 2024 13:06:30 +0000
Message-ID: <311923.rc1601610918@nixpkgs.nixlore.dev>
In-Reply-To: <311923.patch.b85faff72369@nixpkgs.nixlore.dev>
References: <311923@nixpkgs.nixlore.dev> <311923.patch.b85faff72369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311923#discussion_r1601610918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -146,10 +146,11 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>        #!/usr/bin/env nix-shell
>        #!nix-shell -i bash -p curl jq common-updater-scripts
> +      set -euo pipefail
>        url="https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases"
> -      response=$(curl --silent $url)
> -      version=$(jq ".releases[0].version" --raw-output <<< "$response")
> -      update-source-version ${finalAttrs.pname} "$version" --ignore-same-hash
> +      response="$(curl --silent $url)"

```suggestion
      response="$(curl --silent --fail $url)"
```

you can see the difference with eg ``curl --silent -v https://example.com/test`` ``curl --silent --fail -v https://example.com/test``

--fail makes 404 a hard error.
