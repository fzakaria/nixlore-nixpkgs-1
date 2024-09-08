From: "David" <158768360+anewdi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papers: Make thumbnailer file point to absolute path
Date: Sun, 08 Sep 2024 23:31:39 +0000
Message-ID: <340625.patch.8ce371c4840c@nixpkgs.nixlore.dev>
In-Reply-To: <340625@nixpkgs.nixlore.dev>
References: <340625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340625/commits/8ce371c4840c624f49796e32913287ae94092038
X-GitHub-Login: anewdi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows use with nautilus(bubblewrap) even if installed in home.packages
---
 pkgs/by-name/pa/papers/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index efab205c5a8b..bfa2c5d6da2d 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -111,6 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "16"
   ) "-Wno-error=incompatible-function-pointer-types";
 
+  postInstall = ''
+    substituteInPlace $out/share/thumbnailers/papers.thumbnailer \
+      --replace-fail '=papers-thumbnailer' "=$out/bin/papers-thumbnailer"
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
