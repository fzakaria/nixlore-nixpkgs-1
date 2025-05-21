From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] est-sfs: drop
Date: Wed, 21 May 2025 16:48:14 +0000
Message-ID: <409481.patch.733a794906d7@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/733a794906d7bcd2de76be63c0808f69d80eed4f
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained in Nixpkgs

(cherry picked from commit 337d643e89045c129b2907a06e8be8adebd428f7)
---
 pkgs/by-name/es/est-sfs/package.nix | 38 -----------------------------
 pkgs/top-level/aliases.nix          |  2 ++
 2 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/es/est-sfs/package.nix

diff --git a/pkgs/by-name/es/est-sfs/package.nix b/pkgs/by-name/es/est-sfs/package.nix
deleted file mode 100644
index a88578d99248..000000000000
--- a/pkgs/by-name/es/est-sfs/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gsl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "est-sfs";
-  version = "2.03";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/est-usfs/${pname}-release-${version}.tar.gz";
-    sha256 = "1hvamrgagz0xi89w8qafyd9mjrdpyika8zm22drddnjkp4sdj65n";
-  };
-
-  buildInputs = [ gsl ];
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/doc/${pname}
-    cp est-sfs $out/bin
-    cp est-sfs-documentation.pdf $out/share/doc/${pname}
-  '';
-
-  meta = with lib; {
-    homepage = "https://sourceforge.net/projects/est-usfs";
-    description = "Estimate the unfolded site frequency spectrum and ancestral states";
-    mainProgram = "est-sfs";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.bzizou ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a6215db95975..93ff52c827a3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -617,6 +617,8 @@ mapAliases {
 
   erlang_language_platform = throw "erlang_language_platform has been renamed erlang-language-platform"; # added 2025-04-04
 
+  est-sfs = throw "'est-sfs' has been removed as it was unmaintained in Nixpkgs"; # Added 2025-05-18
+
   ethabi = throw "ethabi has been removed due to lack of maintainence upstream and no updates in Nixpkgs"; # Added 2024-07-16
   eww-wayland = lib.warnOnInstantiate "eww now can build for X11 and wayland simultaneously, so `eww-wayland` is deprecated, use the normal `eww` package instead." eww;
 
