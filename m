From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4-layer-shell: fix cross compilation
Date: Tue, 18 Mar 2025 15:54:27 +0000
Message-ID: <390999.patch.2a9bad65c356@nixpkgs.nixlore.dev>
In-Reply-To: <390999@nixpkgs.nixlore.dev>
References: <390999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390999/commits/2a9bad65c356f25e1cb9a632097254b1304cffa2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

devdoc requires emulator to build when cross compiling
---
 pkgs/by-name/gt/gtk4-layer-shell/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtk4-layer-shell/package.nix b/pkgs/by-name/gt/gtk4-layer-shell/package.nix
index 237d40730aaa..8a7bca4cf7ae 100644
--- a/pkgs/by-name/gt/gtk4-layer-shell/package.nix
+++ b/pkgs/by-name/gt/gtk4-layer-shell/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   meson,
+  mesonEmulatorHook,
   ninja,
   pkg-config,
   gtk-doc,
@@ -50,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xml_dtd_43
     vala
     wayland-scanner
-  ];
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
 
   buildInputs = [
     gtk4
