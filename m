From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errbot: add hlad as maintainer
Date: Sat, 19 Apr 2025 10:23:14 +0000
Message-ID: <400030.patch.657d7c500eba@nixpkgs.nixlore.dev>
In-Reply-To: <400030@nixpkgs.nixlore.dev>
References: <400030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400030/commits/657d7c500ebac912a3f68735217f5305220e7c80
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/errbot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/er/errbot/package.nix b/pkgs/by-name/er/errbot/package.nix
index 8ff4c4cf431a..0707e72359ed 100644
--- a/pkgs/by-name/er/errbot/package.nix
+++ b/pkgs/by-name/er/errbot/package.nix
@@ -58,13 +58,13 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "errbot" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/errbotio/errbot/blob/${version}/CHANGES.rst";
     description = "Chatbot designed to be simple to extend with plugins written in Python";
     homepage = "http://errbot.io/";
-    maintainers = [ ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ hlad ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     # flaky on darwin, "RuntimeError: can't start new thread"
     mainProgram = "errbot";
   };
