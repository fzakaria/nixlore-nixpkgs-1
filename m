From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homepage-dashboard: support structured config
Date: Sun, 03 Mar 2024 18:10:54 +0000
Message-ID: <291554.rc1510343494@nixpkgs.nixlore.dev>
In-Reply-To: <291554.rc1509660207@nixpkgs.nixlore.dev>
References: <291554@nixpkgs.nixlore.dev> <291554.rc1509660207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291554#discussion_r1510343494
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -25,31 +27,241 @@ in
> [...]
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +
> +          options.logpath = lib.mkOption {
> +            type = lib.types.str;
> +            default = "/var/log/homepage-dashboard/homepage.log";

I decided to drop this entirely, but also needed to add a patch to the upstream package. The app defaults to logging the same info to both a file and stdout as it's designed to be used in a Docker container with a volume mount. The latest commit just logs to stdout so that it's picked up in the journal, and the app doesn't try to create config directories in awkward places.
