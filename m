From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multiviewer-for-f1: add update script
Date: Sat, 09 Nov 2024 20:21:00 +0000
Message-ID: <336246.rc1835514464@nixpkgs.nixlore.dev>
In-Reply-To: <336246.patch.4c4d96e20f17@nixpkgs.nixlore.dev>
References: <336246@nixpkgs.nixlore.dev> <336246.patch.4c4d96e20f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336246#discussion_r1835514464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
> @@ -90,6 +91,27 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    # Get latest API for packages, store so we only make one request
> +    latest=$(curl -s "https://api.multiviewer.app/api/v1/releases/latest/")
> +
> +    # From the downloaded JSON extract the url, version and id
> +    link=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").url')
> +    id=$(echo $latest | jq -r '.downloads[] | select(.platform=="linux_deb").id')
> +    version=$(echo $latest | jq -r '.version')
> +

I think it would be good to skip the download if the version is already packaged. No need to wastefully download ~150MB.
