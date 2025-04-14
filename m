From: "Supa" <36031171+0Supa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chatterino2: 2.5.2 -> 2.5.3
Date: Mon, 14 Apr 2025 21:45:26 +0000
Message-ID: <398690.patch.b913c2ad221d@nixpkgs.nixlore.dev>
In-Reply-To: <398690@nixpkgs.nixlore.dev>
References: <398690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398690/commits/b913c2ad221d722f10dbc69b6b57c20f9d165032
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino2/common.nix  | 7 ++++++-
 pkgs/by-name/ch/chatterino2/package.nix | 4 ++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
index feca6623b96e..0e8fb6cd4bb1 100644
--- a/pkgs/by-name/ch/chatterino2/common.nix
+++ b/pkgs/by-name/ch/chatterino2/common.nix
@@ -7,6 +7,7 @@
   boost,
   openssl,
   libsecret,
+  libnotify,
   libavif,
   kdePackages,
 }:
@@ -24,13 +25,17 @@ stdenv.mkDerivation {
       qtsvg
       qt5compat
       qtkeychain
+      qtimageformats
     ])
     ++ [
       boost
       openssl
       libsecret
     ]
-    ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      kdePackages.qtwayland
+      libnotify
+    ]
     ++ lib.optional enableAvifSupport libavif;
 
   cmakeFlags = [
diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index cd22b02ec183..fcac73ce5b07 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -12,13 +12,13 @@
   (
     finalAttrs: _: {
       pname = "chatterino2";
-      version = "2.5.2";
+      version = "2.5.3";
 
       src = fetchFromGitHub {
         owner = "Chatterino";
         repo = "chatterino2";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-nrw4dQ7QjPPMbZXMC+p3VgUQKwc1ih6qS13D9+9oNuw=";
+        hash = "sha256-W2sqlqL6aa68aQ3nE161G64x7K7p8iByX03g1dseQbs=";
         fetchSubmodules = true;
       };
 
