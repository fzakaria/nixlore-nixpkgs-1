From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 12:03:42 +0000
Message-ID: <294532.rc1523103143@nixpkgs.nixlore.dev>
In-Reply-To: <294532.r1933927381@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.r1933927381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523103143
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

Should have sourceProvenance set since it's binary, not from source. I'd also prefer a `-bin` suffix for the attr name.
