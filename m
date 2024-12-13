From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: simplify overrides, move out libgit2 patches
Date: Fri, 13 Dec 2024 12:42:32 +0000
Message-ID: <363834.rc1883883613@nixpkgs.nixlore.dev>
In-Reply-To: <363834.rc1878193954@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev> <363834.rc1878193954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834#discussion_r1883883613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -46,14 +47,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
> +    ./patches/libgit2-packbuilder-callback-interruptible.patch
> +  ];
> +
> +  # Only `git apply` can handle git binary patches
> +  prePatch = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
> +    patch() {
> +      git apply

> Maybe not if it works like this?

Yeah, that hooks into stdin, so that works.

> I would assume that most patch args would not work for git apply anyway so it would be better to ignore them.

See my other comment. We should unset the function again and hard fail on errors. Not good to swallow them.
