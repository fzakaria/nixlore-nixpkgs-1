From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Sat, 11 May 2024 14:03:08 +0000
Message-ID: <310847.rc1597453708@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1597453708
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,41 @@
> [...]
> +    sha256 = "sha256-2J4bw5BVZgTEcIn9IuD5Q8/L+8tldDbToDefuxDf85g=";
>    };
> 
> -  # Related: https://github.com/Wikinaut/agrep/pull/11
> -  prePatch = lib.optionalString (stdenv.hostPlatform.isMusl || stdenv.isDarwin) ''
> -    sed -i '1i#include <sys/stat.h>' checkfil.c newmgrep.c recursiv.c
> -  '';
> +  nativeBuildInputs = [ gcc ];

Is this needed? Usually GCC is given by `stdenv`.
