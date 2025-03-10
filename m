From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] i3-swap-focus: init at 0.4.5
Date: Mon, 10 Mar 2025 10:06:54 +0000
Message-ID: <388654.patch.2fa97f57e40e@nixpkgs.nixlore.dev>
In-Reply-To: <388654@nixpkgs.nixlore.dev>
References: <388654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388654/commits/2fa97f57e40e74aa195ce52a1a1a58c86e972542
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-swap-focus/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3-swap-focus/package.nix b/pkgs/by-name/i3/i3-swap-focus/package.nix
index 3211798f2e57..d2c7c070acbc 100644
--- a/pkgs/by-name/i3/i3-swap-focus/package.nix
+++ b/pkgs/by-name/i3/i3-swap-focus/package.nix
@@ -21,13 +21,14 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.wheel
   ];
 
-  dependencies = with python3.pkgs; [
-    i3ipc
+  dependencies = [
+    python3.pkgs.i3ipc
   ];
 
   meta = {
     description = "I3/sway script to toggle between last windows";
     homepage = "https://github.com/olivierlemoal/i3-swap-focus";
+    changelog = "https://github.com/olivierlemoal/i3-swap-focus/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sandptel ];
     platforms = lib.platforms.linux;
