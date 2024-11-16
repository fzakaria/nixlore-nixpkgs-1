From: "moni" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nvtopPackages: set platform accordingly
Date: Sat, 16 Nov 2024 01:50:02 +0000
Message-ID: <356326.patch.088ac6b39eae@nixpkgs.nixlore.dev>
In-Reply-To: <356326@nixpkgs.nixlore.dev>
References: <356326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356326/commits/088ac6b39eae37775b5b6c34516017949ec8e756
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/build-nvtop.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 7d5e2cd79949..953565150765 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Syllo/nvtop";
     changelog = "https://github.com/Syllo/nvtop/releases/tag/${finalAttrs.version}";
     license = licenses.gpl3Only;
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = lib.optional (!apple) platforms.linux ++ lib.optional apple platforms.darwin;
     maintainers = with maintainers; [
       willibutz
       gbtb
