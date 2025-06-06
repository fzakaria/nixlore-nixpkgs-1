From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qxmpp: use finalAttrs
Date: Fri, 06 Jun 2025 07:41:39 +0000
Message-ID: <414449.patch.c1c8a4150e02@nixpkgs.nixlore.dev>
In-Reply-To: <414449@nixpkgs.nixlore.dev>
References: <414449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414449/commits/c1c8a4150e02656c745594feb0072e42d9886726
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmpp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index 7c5380d6b14f..d8cf5f1f85e1 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -11,14 +11,14 @@
   libomemo-c,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qxmpp";
   version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "qxmpp-project";
-    repo = pname;
-    rev = "v${version}";
+    repo = "qxmpp";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-M3F4tNIO3RvDxk/lce8/J6kmQtnsGLILQ15uEzgyfds=";
   };
 
@@ -64,4 +64,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ astro ];
     platforms = with lib.platforms; linux;
   };
-}
+})
