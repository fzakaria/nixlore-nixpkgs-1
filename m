From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] fix(chromium-bin): mainProgram was wrong
Date: Fri, 05 Jul 2024 01:09:44 +0000
Message-ID: <324701.patch.32f5e6951aa6@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/32f5e6951aa6386f12667484909aa19d31f7ce72
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index 774f8d7909ef..5ecfb63fe817 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     description = "An open source web browser from Google";
     license = lib.licenses.bsd3;
     platforms = builtins.attrNames specs;
-    mainProgram = appName;
+    mainProgram = pname;
     maintainers = with lib.maintainers; [
       michaelCTS
     ];
