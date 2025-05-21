From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {k3s,nixos/kubernetes}: use util-linux.withPatches
Date: Wed, 21 May 2025 19:18:16 +0000
Message-ID: <409332.rc2100998715@nixpkgs.nixlore.dev>
In-Reply-To: <409332.patch.99e6554fea1a@nixpkgs.nixlore.dev>
References: <409332@nixpkgs.nixlore.dev> <409332.patch.99e6554fea1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409332#discussion_r2100998715
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -200,6 +200,24 @@ stdenv.mkDerivation rec {
> [...]
> +    # util-linux transitively depends on util-linuxMinimal, and making a change in this file rebuilds
> +    # the world. This lets us decouple hotfixes requiring mass rebuilds from fixing issues for one
> +    # package or module that needs it.
> +    #
> +    # This was originally needed for Kubernetes (#405952 and #407810).
> +    #
> +    # Of course, keep this in sync with staging merges if we do end up needing anything.
> +    withPatches = finalPackage.overrideAttrs (prev: {

This seems pretty overcomplicated for me for something that I don't remember having come up very much before…
