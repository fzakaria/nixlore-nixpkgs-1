From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvtop: fix meta.platforms
Date: Sat, 23 Nov 2024 12:25:00 +0000
Message-ID: <358415.patch.30b3b966c70b@nixpkgs.nixlore.dev>
In-Reply-To: <358415@nixpkgs.nixlore.dev>
References: <358415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358415/commits/30b3b966c70bf343cba9500bb4519673f423795c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/build-nvtop.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 953565150765..01635fef66b4 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Syllo/nvtop";
     changelog = "https://github.com/Syllo/nvtop/releases/tag/${finalAttrs.version}";
     license = licenses.gpl3Only;
-    platforms = lib.optional (!apple) platforms.linux ++ lib.optional apple platforms.darwin;
+    platforms = if apple then platforms.darwin else platforms.linux;
     maintainers = with maintainers; [
       willibutz
       gbtb
