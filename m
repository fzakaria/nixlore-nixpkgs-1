From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Mon, 29 Apr 2024 16:06:09 +0000
Message-ID: <307371.rc1583345773@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582001018@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582001018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1583345773
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-3J0bkr2Yk+MJXilUqOCHsWzuykySv5B1nepmucvA4hg=";
>    };
> +  passthru.updateScript = nix-update-script {};
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake validatePkgConfig ];

The reference was removed, I still don't know why. I will search the commit logs.

Summarizing a bit, `strictDeps =  true` enforces a clearer separation between the various `*buildInputs`. It is helpful e.g. in cross-compilation and porting to other environments.

```
 By default, the run-time/build-time distinction is just a hint for mental clarity, but with strictDeps set it is mostly enforced even in the native case.
```
