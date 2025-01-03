From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 22:08:26 +0000
Message-ID: <370450.rc1902202918@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902202918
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

The only downside with relying on upstream is that we should be prepared for them to publish releases where it breaks and we have to skip a revision or two to PR a fix. Hopefully it doesn't happen for point releases that are security important.

One option is that we could have a postFetch that just always fills in the gaps in package-lock.json. In the usual case it's a no-op. In the bad case it automatically spits out a diff we can then upstream and will continue with the build. In both cases we lock the hash, so there will be no shenanigans.
