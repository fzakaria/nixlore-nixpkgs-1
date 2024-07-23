From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Tue, 23 Jul 2024 19:50:56 +0000
Message-ID: <289690.c2246161399@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2246161399
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `configure` script appears to be trying to test for something on the target platform. Does setting `texinfo_cv_sys_iconv_converts_euc_cn=yes` in `configureFlags` when cross-compiling allow the build to succeed?

Indeed! This seems to work! I guess it's time for a follow-up PR?

```diff
jue@baxxter ~/P/nixpkgs ((3ddf4322))> git diff
diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 9b5959d40e47..99a5d2858e27 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -100,6 +100,7 @@ stdenv.mkDerivation {
     ++ optionals crossBuildTools [
       "--enable-perl-xs=no"
       "TI_AWK=${getBin gawk}/bin/awk"
+      "texinfo_cv_sys_iconv_converts_euc_cn=yes"
     ]
     ++ optional stdenv.isSunOS "AWK=${gawk}/bin/awk";
```
