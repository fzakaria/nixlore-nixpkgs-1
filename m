From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] stdenv/darwin: remove OpenLDAP
Date: Tue, 14 Jan 2025 19:04:36 +0000
Message-ID: <373812.patch.5adcf0a44d62@nixpkgs.nixlore.dev>
In-Reply-To: <373812@nixpkgs.nixlore.dev>
References: <373812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373812/commits/5adcf0a44d628b1b18c578f8b63d67680d708ac4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn’t being built in the bootstrap anyway. We still can’t
run the Meson tests because of issues with pkgconf, which I’ll try
to address another time.
---
 pkgs/stdenv/darwin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 941da31b0cb5..a13eb2cd7816 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -249,7 +249,6 @@ let
       m4
       meson
       ninja
-      openldap
       openssh
       patchutils
       pbzx
@@ -604,8 +603,10 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # Avoid pulling in a full python and its extra dependencies for the llvm/clang builds.
         libxml2 = super.libxml2.override { pythonSupport = false; };
 
-        # Avoid pulling in openldap just to run Meson’s tests.
+        # TODO: The Meson tests fail when using pkgconf, as we do in
+        # the bootstrap. Remove this once that’s fixed.
         meson = super.meson.overrideAttrs { doInstallCheck = false; };
+
         ninja = super.ninja.override { buildDocs = false; };
 
         # pkg-config builds glib, which checks for `arpa/nameser.h` and fails to build if it can’t find it.
