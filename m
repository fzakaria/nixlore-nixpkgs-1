From: "Esteban Macanek" <75503218+EstebanMacanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatsapp-chat-exporter: fix missing dependency
Date: Sat, 25 Jan 2025 17:38:40 +0000
Message-ID: <376761.patch.b2208b584117@nixpkgs.nixlore.dev>
In-Reply-To: <376761@nixpkgs.nixlore.dev>
References: <376761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376761/commits/b2208b5841170dae95ae138079272eaa7af16a10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-chat-exporter/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 339ce42f2be5..bf5633e48c30 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -21,6 +21,7 @@ python3Packages.buildPythonApplication rec {
     jinja2
     pycryptodome
     javaobj-py3
+    vobject
   ];
 
   meta = with lib; {
@@ -34,6 +35,9 @@ python3Packages.buildPythonApplication rec {
     '';
     license = licenses.mit;
     mainProgram = "wtsexporter";
-    maintainers = with maintainers; [ bbenno ];
+    maintainers = with maintainers; [
+      bbenno
+      EstebanMacanek
+    ];
   };
 }
