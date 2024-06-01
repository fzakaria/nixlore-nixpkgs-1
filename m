From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] joypixels: 6.6.0 -> 8.0.0
Date: Sat, 01 Jun 2024 09:16:52 +0000
Message-ID: <305975.c2143375374@nixpkgs.nixlore.dev>
In-Reply-To: <305975@nixpkgs.nixlore.dev>
References: <305975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305975#issuecomment-2143375374
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have caused the following during `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD" `:

```
error: value is a set while a list was expected

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:135:30:

          134|
          135|   isNonSource = sourceTypes: any (t: !t.isSource) sourceTypes;
             |                              ^
          136|

       … while evaluating 'isNonSource'

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:135:17:

          134|
          135|   isNonSource = sourceTypes: any (t: !t.isSource) sourceTypes;
             |                 ^
          136|

       … from call site

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:139:5:

          138|     (attrs ? meta.sourceProvenance) &&
          139|     isNonSource attrs.meta.sourceProvenance;
             |     ^
          140|

       … while evaluating 'hasNonSourceProvenance'

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:137:28:

          136|
          137|   hasNonSourceProvenance = attrs:
             |                            ^
          138|     (attrs ? meta.sourceProvenance) &&

       … from call site

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:154:5:

          153|   hasDeniedNonSourceProvenance = attrs:
          154|     hasNonSourceProvenance attrs &&
             |     ^
          155|     !allowNonSource &&

       … while evaluating 'hasDeniedNonSourceProvenance'

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:153:34:

          152|   # `allowNonSourcePredicate` function.
          153|   hasDeniedNonSourceProvenance = attrs:
             |                                  ^
          154|     hasNonSourceProvenance attrs &&

       … from call site

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:418:13:

          417|       { valid = "no"; reason = "blocklisted"; errormsg = "has a blocklisted license (‘${showLicense attrs.meta.license}’)"; }
          418|     else if hasDeniedNonSourceProvenance attrs then
             |             ^
          419|       { valid = "no"; reason = "non-source"; errormsg = "contains elements not built from source (‘${showSourceType attrs.meta.sourceProvenance}’)"; }

       … while evaluating anonymous lambda

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:400:5:

          399|     in
          400|     attrs:
             |     ^
          401|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … from call site

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:502:18:

          501|   assertValidity = { meta, attrs }: let
          502|       validity = checkValidity attrs;
             |                  ^
          503|       inherit (validity) valid;

       … while evaluating 'assertValidity'

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:501:20:

          500|
          501|   assertValidity = { meta, attrs }: let
             |                    ^
          502|       validity = checkValidity attrs;

       … from call site

       at /Users/patrick/.cache/nixpkgs-review/rev-f16922fb3d4cb807e8a9dc6423ab51c13ace4592-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:565:14:

          564|   };
          565|   validity = checkMeta.assertValidity { inherit meta attrs; };
             |              ^
          566|

       … while querying the derivation named 'joypixels-8.0.0'
```
