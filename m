From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: parameterize native compilation patch
Date: Fri, 08 Nov 2024 04:03:50 +0000
Message-ID: <353137.rc1833665491@nixpkgs.nixlore.dev>
In-Reply-To: <353137.rc1828206076@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev> <353137.rc1828206076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137#discussion_r1833665491
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -147,25 +162,7 @@ mkDerivation (finalAttrs: {
> [...]
> -          # Executable paths necessary for compilation (ld, as):
> -          "${lib.getBin stdenv.cc.cc}/bin"
> -          "${lib.getBin stdenv.cc.bintools}/bin"
> -          "${lib.getBin stdenv.cc.bintools.bintools}/bin"
> -        ])));
> -    })
> -  ];
> +  patches = patches fetchpatch ++ lib.optionals withNativeCompilation [ nativeCompilationPatch ];

Hmm, formatting makes the diff larger than needed and harder to review.  Could you keep the old format?  We can do formatting in a future PR or leave it to the tree-wide one.
