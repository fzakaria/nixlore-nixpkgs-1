From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghostscript: fix installCheck on aarch64-darwin
Date: Tue, 03 Dec 2024 19:03:07 +0000
Message-ID: <361524.patch.aedaa55c4d1b@nixpkgs.nixlore.dev>
In-Reply-To: <361524@nixpkgs.nixlore.dev>
References: <361524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361524/commits/aedaa55c4d1be53b9814a846269f62f01b080c47
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 229a8f75f509bc4095da85782086aa391bfc9de9)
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
 
