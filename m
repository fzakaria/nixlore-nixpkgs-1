From: =?utf-8?q?=C5=A0imon_Brandner?= <simon.bra.ag@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] `tailor-gui`: temporary fix for UI bugs
Date: Fri, 29 Dec 2023 14:39:57 +0000
Message-ID: <277548.patch.63ab0ce560e2@nixpkgs.nixlore.dev>
In-Reply-To: <277548@nixpkgs.nixlore.dev>
References: <277548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277548/commits/63ab0ce560e2275e9596b6f2fbd72a310ecd7726
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Šimon Brandner <simon.bra.ag@gmail.com>
---
 pkgs/os-specific/linux/tailor-gui/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
index 86964ab4d36a..48cd3d4e5f87 100644
--- a/pkgs/os-specific/linux/tailor-gui/default.nix
+++ b/pkgs/os-specific/linux/tailor-gui/default.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation {
     gtk4
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/tailor_gui \
+      --set GDK_BACKEND "x11"
+  '';
+
   meta = with lib; {
     description = "Rust GUI for interacting with hardware from TUXEDO Computers";
     longDescription = ''
