From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 03:14:33 +0000
Message-ID: <307371.rc1582004071@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582000824@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582000824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582004071
X-GitHub-Login: AndersonTorres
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

- "Keeping next" is not relevant. This is not an imperative language, the order of attributes does not matter.
- Scattered `passthru` attributes is strictly less legible.
- Hammering Guide: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md

----------

- I concede the unfurling point. My intention is that usually other tests can be added in the future, but indeed it is less legible as it stands now.
