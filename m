From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 06:15:10 +0000
Message-ID: <329721.rc1713210886@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712951459@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712951459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713210886
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  # For some reason libxml2 package headers are in subdirectory and thus aren’t
> +  # picked up by stdenv’s C compiler wrapper (see ccWrapper_addCVars). This
> +  # doesn’t really belong here and either should be part of libxml2 package or
> +  # libxml2 in Nixpkgs can just fix their header paths.
> +  env.NIX_CFLAGS_COMPILE = "-isystem ${libxml2.dev}/include/libxml2";

Yes, but I believe that in this case it’s actually an issue with Nixpkgs package because it’s namespaced twice, i.e. `include/libxml2/libxml/xmlwriter.h` instead of `include/libxml/xmlwriter.h`…

The libxml’s project documentation uses `#include <libxml/xmlwriter.h>` in examples as well and that just doesn’t work with C compiler wrapper and hooks in Nixpkgs because of this unnecessary namespacing (stdenv only adds top-level `include` directory for each package to the C header search path).
