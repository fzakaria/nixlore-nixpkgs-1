From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 02:50:06 +0000
Message-ID: <307371.rc1582001518@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582000824@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582000824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582001518
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> -      --replace '=''${prefix}//' '=/' \
> -      --replace '=''${exec_prefix}//' '=/'
> +    substituteInPlace "$out"/lib/pkgconfig/miniz.pc \
> +      --replace-fail '=''${prefix}//' '=/' \
> +      --replace-fail '=''${exec_prefix}//' '=/'
>    '';
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

Why?  I find this strictily less legible:
- `updateScript` isn't kept next to the relevant attribute (`src`) anymore ;
- unfurling attrsets, rather than using `a.b = ...`, is pretty unidiomatic.
