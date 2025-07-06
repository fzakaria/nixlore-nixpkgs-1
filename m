From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 23:50:41 +0000
Message-ID: <422909.rc2188742020@nixpkgs.nixlore.dev>
In-Reply-To: <422909.patch.7177cb151724@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.patch.7177cb151724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2188742020
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -162,6 +162,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    passthru = {
>      inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
>      webadmin = callPackage ./webadmin.nix { };
> +    spam-filter = callPackage ./spam-filter.nix { };

The webadmin seems to be available as the top-level package `stalwart-mail-webadmin`. Perhaps we want to add this to `pkgs/top-level/all-packages.nix` as well (i.e., as `stalwart-mail-spam-filter`)?
