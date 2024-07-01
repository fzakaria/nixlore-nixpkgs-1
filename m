From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ffado: fix eval
Date: Mon, 01 Jul 2024 14:40:06 +0000
Message-ID: <323822.patch.ecfc551ff878@nixpkgs.nixlore.dev>
In-Reply-To: <323822@nixpkgs.nixlore.dev>
References: <323822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323822/commits/ecfc551ff8782a494718639c8b807c439f951d30
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ffado/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 47112a26c203..3c13b9604059 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -63,7 +63,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     desktop-file-utils
-    (scons.override { python3 = python311; })
+    (scons.override { python3Packages = python311.pkgs; })
     pkg-config
     which
     python
