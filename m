From: "damccull" <401104+damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] filebot: replace included libmediainfo with nix supplied version
Date: Sat, 28 Sep 2024 11:05:21 +0000
Message-ID: <345071.patch.20b555bd11f5@nixpkgs.nixlore.dev>
In-Reply-To: <345071@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071/commits/20b555bd11f57b0f3c42f9f38d3135fe7669344c
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The included version is build against CURL_GNUTLS_3, but nixpkgs
supplies CURL_GNUTLS_4, and nixpkgs.libmediainfo is built against this.
This commit replaces the supplied library with the nixpkgs version to
fix the program not loading the libmediainfo library at all.
---
 pkgs/by-name/fi/filebot/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index 904719c79616..41505c1923ed 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -83,6 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
       }
     # Expose the binary in bin to make runnable.
     ln -s $out/opt/filebot.sh $out/bin/filebot
+
+    # Delete the built-in libmediainfo so the program has to use the nixpkgs version
+    rm $out/opt/lib/**/libmediainfo.so
+    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-aarch64/libmediainfo.so
+    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-armv7l/libmediainfo.so
+    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-x86_64/libmediainfo.so
   '';
 
   passthru.updateScript = genericUpdater {
