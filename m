From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libzim: Add upstream icu76 compat patch
Date: Fri, 28 Feb 2025 17:19:59 +0000
Message-ID: <385849.patch.2265e3014c02@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849/commits/2265e3014c02f57663eeac2f447a59fe419e4f0a
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzim/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libzim/package.nix b/pkgs/by-name/li/libzim/package.nix
index d9366ccffca9..288eb8eab8dc 100644
--- a/pkgs/by-name/li/libzim/package.nix
+++ b/pkgs/by-name/li/libzim/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   icu,
   meson,
   ninja,
@@ -23,6 +24,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-z22+cDlFQtLMLFh5+7Nt9LsGFyBPi3HeZhYb0LK86Oc=";
   };
 
+  patches = [
+    # Upstream patch for ICU76 compatibility.
+    # https://github.com/openzim/libzim/pull/936
+    (fetchpatch {
+      url = "https://github.com/openzim/libzim/commit/4a42b3c6971c9534b104f48f6d13db8630a97d2f.patch";
+      hash = "sha256-FjaGZ2bI1ROLg3rvWIGLbVoImGr51MbWjbBj+lGj1rs=";
+    })
+  ];
+
   nativeBuildInputs = [
     ninja
     meson
