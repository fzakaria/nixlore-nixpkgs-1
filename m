From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdepim-runtime: build with libetebase
Date: Tue, 30 Jul 2024 07:48:57 +0000
Message-ID: <331037.patch.b8a629e85c43@nixpkgs.nixlore.dev>
In-Reply-To: <331037@nixpkgs.nixlore.dev>
References: <331037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331037/commits/b8a629e85c43938b97cabc10eadc32703aa4b746
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #330893
---
 pkgs/kde/gear/kdepim-runtime/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/kde/gear/kdepim-runtime/default.nix b/pkgs/kde/gear/kdepim-runtime/default.nix
index bbbe74e07fdb..56d705f40a5c 100644
--- a/pkgs/kde/gear/kdepim-runtime/default.nix
+++ b/pkgs/kde/gear/kdepim-runtime/default.nix
@@ -1,19 +1,21 @@
 {
   mkKdeDerivation,
+  pkg-config,
   shared-mime-info,
   qtnetworkauth,
   qtspeech,
   qtwebengine,
   cyrus_sasl,
   lib,
-  libkgapi
+  libetebase,
+  libkgapi,
 }:
 mkKdeDerivation {
   pname = "kdepim-runtime";
 
-  extraNativeBuildInputs = [shared-mime-info];
-  # FIXME: libkolabxml, libetebase
-  extraBuildInputs = [qtnetworkauth qtspeech qtwebengine cyrus_sasl];
+  extraNativeBuildInputs = [pkg-config shared-mime-info];
+  # FIXME: libkolabxml
+  extraBuildInputs = [qtnetworkauth qtspeech qtwebengine cyrus_sasl libetebase];
 
   qtWrapperArgs = [
     "--prefix SASL_PATH : ${lib.makeSearchPath "lib/sasl2" [ cyrus_sasl.out libkgapi ]}"
