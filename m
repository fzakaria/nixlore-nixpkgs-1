From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Sat, 04 Jan 2025 07:18:58 +0000
Message-ID: <370450.rc1902668795@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902668795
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

That seems to be fairly normal: see for example, https://nixpkgs-update-logs.nix-community.org/mattermost/2024-12-08.log
