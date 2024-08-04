From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Sun, 04 Aug 2024 13:36:15 +0000
Message-ID: <332229.rc1703204168@nixpkgs.nixlore.dev>
In-Reply-To: <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703204168
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -159,116 +168,198 @@ let
> [...]
> -      #!/usr/bin/env nix-shell
> -      #!nix-shell -i bash -p curl jq common-updater-scripts
> -      set -euo pipefail
> -      url="https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases"
> -      response="$(curl --silent --fail $url)"
> -      version="$(jq ".releases[0].version" --raw-output <<< $response)"
> -      update-source-version ${finalAttrs.pname} $version --ignore-same-hash
> +    unpackPhase = ''

Hook is missing
