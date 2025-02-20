From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: fix build and bump version
Date: Thu, 20 Feb 2025 19:45:31 +0000
Message-ID: <383049.rc1964238471@nixpkgs.nixlore.dev>
In-Reply-To: <383049.patch.e5719fa13af4@nixpkgs.nixlore.dev>
References: <383049@nixpkgs.nixlore.dev> <383049.patch.e5719fa13af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383049#discussion_r1964238471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
> @@ -21,55 +22,50 @@ let
> [...]
>      src = "${src}/editors/code";
> -    outputs = [
> -      "vsix"
> -      "out"
> +    npmDepsHash = "sha256-0frOGphtzO6z8neSEYfjyRYrM6zEO3wId/TACblZkxM=";
> +    buildInputs = [
> +      pkgsBuildBuild.libsecret
>      ];

There *needs* to be a better way to do this

Without it, the npm configure phase cannot find libsecret at all (as the `PKG_CONFIG_PATH` isn’t set up correctly) and the soonest hook i can change the PKG_CONFIG_PATH at appears to be *before* `PKG_CONFIG_PATH_HOST` is set.

Hardcoding PKG_CONFIG_PATH is an option but that seems like even more of a hack.

~~The change between this and the previous revision of this PR is that this should work when cross-compiling [i am testing it out right now]~~

testing it out it cannot find pkg-config when cross compiling
