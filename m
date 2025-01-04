From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Sat, 04 Jan 2025 05:07:48 +0000
Message-ID: <370450.rc1902290133@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902290133
X-GitHub-Login: fsagbuya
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

2. Command results to this using the `nix-update-script` rather than the custom updater `update.sh`:
```
Running update for:
 - mattermost-9.11.6: UPDATING ...
 - mattermost-9.11.6: ERROR

--- SHOWING ERROR LOG FOR mattermost-9.11.6 ----------------------
nix_update.errors.VersionError: Not version matched the regex. The following versions were found:
v10.4.0-rc3
v10.4.0-rc2
v10.1.6
v10.1.6-rc1
v10.1.5
v10.4.0-rc1
v10.3.1
v10.3.1-rc1
v10.2.1
v10.1.4
```
