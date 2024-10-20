From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] coyim: fix build on aarch64
Date: Sun, 20 Oct 2024 17:16:39 +0000
Message-ID: <350062.patch.200961e8f289@nixpkgs.nixlore.dev>
In-Reply-To: <350062@nixpkgs.nixlore.dev>
References: <350062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350062/commits/200961e8f28974b89bdb218139e1bc3e4395b5d5
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coyim/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coyim/package.nix b/pkgs/by-name/co/coyim/package.nix
index 60da34d0f2ac..182aef00b98e 100644
--- a/pkgs/by-name/co/coyim/package.nix
+++ b/pkgs/by-name/co/coyim/package.nix
@@ -38,15 +38,16 @@ buildGoModule {
     adwaita-icon-theme
   ];
 
+  postPatch = ''
+    # fixes build on aarch64
+    rm -v windows_amd64_icon.syso
+  '';
+
   meta = {
     description = "Safe and secure chat client";
     mainProgram = "coyim";
     homepage = "https://coy.im/";
     license = lib.licenses.gpl3;
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
     broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ PapayaJackal ];
   };
