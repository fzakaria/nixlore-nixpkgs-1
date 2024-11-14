From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: fix installCheck on aarch64-darwin
Date: Thu, 14 Nov 2024 08:32:37 +0000
Message-ID: <355853.patch.229a8f75f509@nixpkgs.nixlore.dev>
In-Reply-To: <355853@nixpkgs.nixlore.dev>
References: <355853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355853/commits/229a8f75f509bc4095da85782086aa391bfc9de9
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 51fa6cda5dee..85c814cd9ba2 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -149,6 +149,10 @@ stdenv.mkDerivation rec {
 
   # validate dynamic linkage
   doInstallCheck = true;
+  preInstallCheck = if stdenv.hostPlatform.isDarwin then ''
+    DYLD_LIBRARY_PATH=$out/lib
+    export DYLD_LIBRARY_PATH
+  '' else null;
   installCheckPhase = ''
     runHook preInstallCheck
 
