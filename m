From: "David" <158768360+anewdi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papers: Make thumbnailer file point to absolute path
Date: Mon, 23 Sep 2024 11:30:10 +0000
Message-ID: <343940.patch.06bd95b2a387@nixpkgs.nixlore.dev>
In-Reply-To: <343940@nixpkgs.nixlore.dev>
References: <343940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343940/commits/06bd95b2a3870a9802229d355022f6c1678d2e7c
X-GitHub-Login: anewdi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows use with nautilus(bubblewrap) even if installed in home.packages

(cherry picked from commit 8ce371c4840c624f49796e32913287ae94092038)
---
 pkgs/by-name/pa/papers/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index e599b4a779d1..7595558fbd3d 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -105,6 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dkeyring=disabled"
   ];
 
+  postInstall = ''
+    substituteInPlace $out/share/thumbnailers/papers.thumbnailer \
+      --replace-fail '=papers-thumbnailer' "=$out/bin/papers-thumbnailer"
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
   '';
