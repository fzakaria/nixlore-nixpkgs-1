From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: simplify overrides, move out libgit2 patches
Date: Tue, 10 Dec 2024 16:11:50 +0000
Message-ID: <363834.rc1878390771@nixpkgs.nixlore.dev>
In-Reply-To: <363834.rc1878193954@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev> <363834.rc1878193954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834#discussion_r1878390771
X-GitHub-Login: Mic92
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

I would assume that most patch args would not work for `git apply` anyway so it would be better to ignore them.
