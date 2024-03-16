From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 12:59:07 +0000
Message-ID: <296009.rc1527169837@nixpkgs.nixlore.dev>
In-Reply-To: <296009.patch.74c55dbb2546@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.patch.74c55dbb2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527169837
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    See: <https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1987359650>
> +  */
> +  passthru.updateScript = writeScript "update-proton-ge" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl jq common-updater-scripts
> +    repo="https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases"
> +    version="$(curl -sL "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output)"
> +    update-source-version proton-ge-custom "$version"

```suggestion
    update-source-version proton-ge-bin "$version"
```

that has to reflect the packages attributes name, so i assume currently updating would throw an error
