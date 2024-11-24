From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: 4.0 -> 4.0.2
Date: Sun, 24 Nov 2024 21:27:59 +0000
Message-ID: <352164.rc1855541561@nixpkgs.nixlore.dev>
In-Reply-To: <352164.patch.c22c8ad5b4ef@nixpkgs.nixlore.dev>
References: <352164@nixpkgs.nixlore.dev> <352164.patch.c22c8ad5b4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352164#discussion_r1855541561
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -1,64 +1,58 @@
> [...]
> -    })
> -  ];
> -
>    postPatch = ''
>      substituteInPlace bindings/swig/src/auditswig.i \
> -      --replace "/usr/include/linux/audit.h" \
> +      --replace-fail "/usr/include/linux/audit.h" \
>                  "${linuxHeaders}/include/linux/audit.h"

Would prefer to see the alignment here fixed or removed. But not a blocker.
