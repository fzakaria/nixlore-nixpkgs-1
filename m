From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 22 Apr 2024 18:07:57 +0000
Message-ID: <298388.rc1575176635@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545507973@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545507973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1575176635
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -100,6 +100,16 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      })
> +    (fetchpatch {
> +      name = "Improve-hipamd-compat-check.patch";
> +      url = "https://github.com/GZGavinZhao/clr/commit/f52172a0767f88bf386dc615a3354156d023bdb8.patch";
> +      hash = "sha256-kbEeJsQgAxbNfBCPB2Jny4z526UAnIxHNQLGsD2iFvg=";
> +    })
> +    (fetchpatch {
> +      name = "improve-rocclr-isa-compatibility-check.patch";

This looks good.

For the ´rocclr isa compatibility check´, are you aware that the new patch is slightly different?

Just asking to make sure this is intended.
```diff
1d0
< From 2783c57b0f225ad8bc553e2d244837d57d8375bc Mon Sep 17 00:00:00 2001
4c3
< Subject: [PATCH] improve rocclr isa compatibility check
---
> Subject: improve rocclr isa compatibility check
17,18d15
< 
< Signed-off-by: Gavin Zhao <git@gzgz.dev>
20,21c17,18
<  rocclr/device/device.cpp | 39 ++++++++++++++++++++++++++++++++++++---
<  1 file changed, 36 insertions(+), 3 deletions(-)
---
>  rocclr/device/device.cpp | 45 ++++++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 42 insertions(+), 3 deletions(-)
23,24d19
< diff --git a/rocclr/device/device.cpp b/rocclr/device/device.cpp
< index 0249f31d6..739bb027c 100644
27c22
< @@ -234,10 +234,43 @@ std::string Isa::isaName() const {
---
> @@ -232,10 +232,49 @@
49,51c44,47
< +        const std::array<uint32_t, 4> equivalent_gfx90x = { 0, 2, 9, 12 };
< +        if (Contains(equivalent_gfx90x, codeObjectIsa.versionStepping()) &&
< +            Contains(equivalent_gfx90x, agentIsa.versionStepping())) {
---
> +      const std::array<uint32_t, 4> gfx900_equivalent = { 0, 2, 9, 12 };
> +      const std::array<uint32_t, 5> gfx900_superset = { 0, 2, 6, 9, 12 };
> +      if (Contains(gfx900_equivalent, codeObjectIsa.versionStepping()) &&
> +          Contains(gfx900_superset, agentIsa.versionStepping())) {
55a52,55
> +        const std::array<uint32_t, 1> gfx1010_equivalent = { 0 };
> +        const std::array<uint32_t, 4> gfx1010_superset = { 0, 1, 2, 3 };
> +        if (Contains(gfx1010_equivalent, codeObjectIsa.versionStepping()) &&
> +            Contains(gfx1010_superset, agentIsa.versionStepping())) {
56a57
> +        }
```
