From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] n8n: fix build on darwin
Date: Mon, 29 Apr 2024 16:54:58 +0000
Message-ID: <307799.patch.e9aff877a78d@nixpkgs.nixlore.dev>
In-Reply-To: <307799@nixpkgs.nixlore.dev>
References: <307799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307799/commits/e9aff877a78db6f6c9891e5381d35b6b89c78548
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3adb3b6906dddedaba20e52db134bd82b0f69fb)
---
 pkgs/applications/networking/n8n/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/n8n/default.nix b/pkgs/applications/networking/n8n/default.nix
index 5d9b68e76839..7677abfb0ccf 100644
--- a/pkgs/applications/networking/n8n/default.nix
+++ b/pkgs/applications/networking/n8n/default.nix
@@ -10,6 +10,7 @@ nodePackages.n8n.override {
   nativeBuildInputs = [
     pkgs.nodePackages.node-pre-gyp
     pkgs.which
+    pkgs.xcbuild
   ];
 
   buildInputs = [
