From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dino: fix build with newer vala
Date: Sun, 05 May 2024 16:32:52 +0000
Message-ID: <309306.patch.cd5501725729@nixpkgs.nixlore.dev>
In-Reply-To: <309306@nixpkgs.nixlore.dev>
References: <309306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309306/commits/cd5501725729e298c53fd7add81603c584a34ff2
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/dino/default.nix           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 19e84a5f3079..6a4374d3ecf8 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -21,6 +21,7 @@
 , gst-plugins-bad
 , gst-vaapi
 , webrtc-audio-processing
+, fetchpatch2
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +35,20 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-smy/t6wTCnG0kuRFKwyeLENKqOQDhL0fZTtj3BHo6kw=";
   };
 
+  patches = [
+    # see https://github.com/dino/dino/issues/1576
+    # remove after next release
+    (fetchpatch2 {
+      name = "fix-build-with-newer-vala.patch";
+      url = "https://github.com/dino/dino/commit/657502955567dd538e56f300e075c7db52e25d74.patch";
+      # plugin was moved from plugins/gpgme-vala/vapi/gpgme_public.vapi to plugins/openpgp/vapi/gpgme.vapi
+      # hence, move the patch back so it applies properly
+      # also, unindent patch by 4 spaces
+      decode = "sed -e 's|        |    |g' -e 's|plugins/openpgp/vapi/gpgme.vapi|plugins/gpgme-vala/vapi/gpgme_public.vapi|g'";
+      hash = "sha256-WFKgAvtg9jACujwFz60hMBNdp29HSgz0JZWcWKaeJeo=";
+    })
+  ];
+
   postPatch = ''
     # don't overwrite manually set version information
     substituteInPlace CMakeLists.txt \
