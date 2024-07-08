From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sageWithDoc: python 3.12 fixes
Date: Mon, 08 Jul 2024 19:30:09 +0000
Message-ID: <323426.rc1669178834@nixpkgs.nixlore.dev>
In-Reply-To: <323426.patch.ff2707a8dc5e@nixpkgs.nixlore.dev>
References: <323426@nixpkgs.nixlore.dev> <323426.patch.ff2707a8dc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323426#discussion_r1669178834
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/patches/gap-element-crash.patch b/pkgs/applications/science/math/sage/patches/gap-element-crash.patch
> @@ -0,0 +1,18 @@
> [...]
> +@@ -35,6 +35,13 @@ from sage.structure.coerce cimport coercion_model as cm
> + ### helper functions to construct lists and records ########################
> + ############################################################################
> + 
> ++
> ++cdef extern from *:
> ++    """
> ++    #pragma GCC optimize("O1")

This is a big hack, but Sage is missing a lot of `volatile` variable qualifiers and https://github.com/sagemath/sage/pull/37951 wasn't enough to stop the crashes with Python 3.12 and the newest GCC. I will keep investigating this, but this seems like an acceptable compromise for now. I don't think `clang` implements the exact same optimizations, so a GCC-only fix seems OK.
