From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsclite: enable loading pcsclite_real delegate
Date: Mon, 06 May 2024 13:20:01 +0000
Message-ID: <309560.patch.c2153abbea6a@nixpkgs.nixlore.dev>
In-Reply-To: <309560@nixpkgs.nixlore.dev>
References: <309560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309560/commits/c2153abbea6aed7d385d857365ec8ee0e633ff7d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/security/pcsclite/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index b078ee737bd9..8dc2ba228329 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -66,6 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # pcsc-spy is a debugging utility and it drags python into the closure
     moveToOutput bin/pcsc-spy "$dev"
+
+    # libpcsclite loads its delegate (libpcsclite_real) dynamically.
+    # To avoid downstream wrapping/patching, we add libpcsclite_real to the lib
+    # Relevant code: https://salsa.debian.org/rousseau/PCSC/-/blob/773be65d160da07de2fc34616af475e06dbaa343/src/libredirect.c#L128
+    patchelf $lib/lib/libpcsclite.so.1 \
+      --add-needed libpcsclite_real.so.1
   '';
 
   enableParallelBuilding = true;
