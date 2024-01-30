From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Tue, 30 Jan 2024 23:31:14 +0000
Message-ID: <282798.rc1472114681@nixpkgs.nixlore.dev>
In-Reply-To: <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1472114681
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -199,12 +199,17 @@ let
> [...]
>          [source."${gitParts.url}${lib.optionalString (gitParts ? type) "?${gitParts.type}=${gitParts.value}"}"]
>          git = "${gitParts.url}"
>          ${lib.optionalString (gitParts ? type) "${gitParts.type} = \"${gitParts.value}\""}
> -        replace-with = "vendored-sources"
> +        replace-with = "vendored-sources-git-${gitParts.sha}"
> +        [source.vendored-sources-git-${gitParts.sha}]
> +        directory = "cargo-vendor-dir/git-${gitParts.sha}"
> +

Checking EditorConfig fails, but I would like to include a blank line for readability.
