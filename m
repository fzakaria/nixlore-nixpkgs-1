From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssdp_1_6: don't depend on pandoc on exotic platforms
Date: Sun, 04 May 2025 17:30:18 +0000
Message-ID: <404162.patch.3c74ac27e649@nixpkgs.nixlore.dev>
In-Reply-To: <404162@nixpkgs.nixlore.dev>
References: <404162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404162/commits/3c74ac27e649cf32c860eef8335ee27f201d43f2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gssdp/1.6.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gssdp/1.6.nix b/pkgs/development/libraries/gssdp/1.6.nix
index 004e9c3dfce9..04fe20f2d477 100644
--- a/pkgs/development/libraries/gssdp/1.6.nix
+++ b/pkgs/development/libraries/gssdp/1.6.nix
@@ -7,6 +7,7 @@
   pkg-config,
   gobject-introspection,
   vala,
+  enableManpages ? !stdenv.buildPlatform.isLoongArch64 && !stdenv.buildPlatform.isRiscV64,
   pandoc,
   gi-docgen,
   python3,
@@ -41,10 +42,9 @@ stdenv.mkDerivation rec {
     pkg-config
     gobject-introspection
     vala
-    pandoc
     gi-docgen
     python3
-  ];
+  ] ++ lib.optionals enableManpages [ pandoc ];
 
   buildInputs = [
     libsoup_3
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Dsniffer=false"
+    (lib.mesonBool "manpages" enableManpages)
   ];
 
   doCheck = true;
