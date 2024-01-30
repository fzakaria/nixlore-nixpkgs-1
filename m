From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Tue, 30 Jan 2024 23:33:32 +0000
Message-ID: <282798.rc1472116108@nixpkgs.nixlore.dev>
In-Reply-To: <282798.rc1472114681@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.rc1472114681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1472116108
X-GitHub-Login: kirillrdy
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

editor config doesn't complain about blank line, it complains about training whitespace on this line
