From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z88dk: 2.3 -> 2.3-unstable-2025-01-08
Date: Sat, 11 Jan 2025 17:22:37 +0000
Message-ID: <372989.patch.ca0a5193e3ee@nixpkgs.nixlore.dev>
In-Reply-To: <372989@nixpkgs.nixlore.dev>
References: <372989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372989/commits/ca0a5193e3ee90749df6dad0df5cab3382d0bb40
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z8/z88dk/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/z8/z88dk/package.nix b/pkgs/by-name/z8/z88dk/package.nix
index 68bd1d1ff469..2896135dbb15 100644
--- a/pkgs/by-name/z8/z88dk/package.nix
+++ b/pkgs/by-name/z8/z88dk/package.nix
@@ -105,13 +105,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "z88dk";
-  version = "2.3";
+  version = "2.3-unstable-2025-01-08";
 
   src = fetchFromGitHub {
     owner = "z88dk";
     repo = "z88dk";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-CHTORgK6FYIO6n+cvTUX4huY2Ek5FuHrs40QN5NZX44=";
+    rev = "e223137af42ed0332b11fa6185268246293245c4";
+    hash = "sha256-m0ZEAfKISEqzsh4VNXwRSceBC4uWmIIdi5cw+7lEC9o=";
     fetchSubmodules = true;
   };
 
@@ -199,7 +199,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.z88dk.org";
     description = "z80 Development Kit";
     license = licenses.clArtistic;
-    maintainers = [ maintainers.siraben ];
+    maintainers = with maintainers; [
+      siraben
+      hzeller
+    ];
     platforms = platforms.unix;
   };
 })
