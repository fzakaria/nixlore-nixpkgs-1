From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wavpack: fix build with gettext 0.25
Date: Mon, 23 Jun 2025 16:23:33 +0000
Message-ID: <419316.patch.ff88aad3eb75@nixpkgs.nixlore.dev>
In-Reply-To: <419316@nixpkgs.nixlore.dev>
References: <419316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419316/commits/ff88aad3eb75cee99064fb69069463c96f044109
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavpack/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wavpack/package.nix b/pkgs/by-name/wa/wavpack/package.nix
index 18618982b0fe..0507febfb0f5 100644
--- a/pkgs/by-name/wa/wavpack/package.nix
+++ b/pkgs/by-name/wa/wavpack/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gettext,
   autoreconfHook,
+  gettextAutoreconfCompatHook,
   libiconv,
 }:
 
@@ -13,7 +14,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    gettextAutoreconfCompatHook
+  ];
   buildInputs = [ libiconv ];
 
   # autogen.sh:9
