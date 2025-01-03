From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 21:56:59 +0000
Message-ID: <370450.rc1902197241@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902197241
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

Yeah, that's true. I think we may have luck with Mattermost.

Note that I ran into this exact issue for Mattermost plugins:

https://github.com/NixOS/nixpkgs/blob/817bc69c28e4e23349082a17453ab0f259abcc1f/nixos/doc/manual/configuration/mattermost.chapter.md
 
> Here is how to build the above Todo plugin. Note that we rely on package-lock.json being assembled correctly, so must use a version where it is! If there is no lockfile or the lockfile is incorrect, Nix cannot fetch NPM build and runtime dependencies for a sandbox build. 

I was originally trying to get the webapp and plugin build to be the exact same build process in #208181 but ran headfirst into this. Picking the correct upstream version ended up being my solution for plugins.
