From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-sourceEquivalence: init
Date: Sun, 31 Mar 2024 20:29:26 +0000
Message-ID: <300542.rc1545797611@nixpkgs.nixlore.dev>
In-Reply-To: <300542.patch.fdb304d61d9f@nixpkgs.nixlore.dev>
References: <300542@nixpkgs.nixlore.dev> <300542.patch.fdb304d61d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300542#discussion_r1545797611
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
> @@ -53,6 +53,16 @@ stdenv.mkDerivation (finalAttrs: {
>      tests.pkg-config = testers.hasPkgConfigModules {
>        package = finalAttrs.finalPackage;
>      };
> +    tests.source-equivalence = testers.sourceEquivalence {
> +      # No, this is not an exception to the header note.

This actually won't work because `fetchpatch` is a dependency of `expat`.
