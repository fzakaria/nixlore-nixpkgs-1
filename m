From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Sat, 04 Jan 2025 00:49:37 +0000
Message-ID: <370450.rc1902254891@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902254891
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -32,14 +34,54 @@ buildGoModule rec {
> [...]
> +  webapp = buildNpmPackage rec {
> +    pname = "mattermost-webapp";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/webapp";
> +
> +    # Fix build dependency conflicts
> +    patchedPackageJSON = runCommand "package.json" { } ''

In case why to use npmDeps here was a little opaque:

https://github.com/Mic92/nix-update/blob/main/nix_update/eval.py#L196

It makes sense that nix-update would correctly update it since this is how it deals with the go vendor hash too (which historically has worked for Mattermost). We were using offlineCache as a hack for the frontend tarball hash but can use the real npmDeps now that we have a way to build the frontend.
