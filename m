From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 15:50:46 +0000
Message-ID: <294532.rc1523521362@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523103143@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523103143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523521362
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    #!nix-shell -i bash -p curl jq common-updater-scripts
> +
> +    repo="https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases"
> +    version="$(curl -sL "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output)"
> +    update-source-version proton-ge-custom "$version"
> +  '';
> +
> +  meta = {

There will likely be a regular from-source proton-ge at some point. Not having the suffix would put us in an annoying spot.

If anything, I'd drop the `custom` bit: `proton-ge-bin`.

`binaryNativeCode`.
