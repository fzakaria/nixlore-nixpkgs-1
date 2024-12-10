From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: simplify overrides, move out libgit2 patches
Date: Tue, 10 Dec 2024 14:24:02 +0000
Message-ID: <363834.rc1878193746@nixpkgs.nixlore.dev>
In-Reply-To: <363834.patch.250fffe34460@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev> <363834.patch.250fffe34460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834#discussion_r1878193746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -46,14 +47,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ./patches/libgit2-mempack-thin-packfile.patch
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
> +    ./patches/libgit2-packbuilder-callback-interruptible.patch
> +  ];
> +
> +  # Only `git apply` can handle git binary patches
> +  prePatch = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
> +    patch() {

Should we unset the function in postPatch again?
