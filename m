From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/screen: change screenrc assertion to warning
Date: Fri, 08 Dec 2023 04:10:53 +0000
Message-ID: <272819.patch.422a4e7a29cb@nixpkgs.nixlore.dev>
In-Reply-To: <272819@nixpkgs.nixlore.dev>
References: <272819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272819/commits/422a4e7a29cb7bab6db4f7309da68b3f123cbe50
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/screen.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
index 41bfb5d7809a..acd8ed06e815 100644
--- a/nixos/modules/programs/screen.nix
+++ b/nixos/modules/programs/screen.nix
@@ -24,11 +24,15 @@ in
 
   config = {
     # TODO: Added in 24.05, remove before 24.11
-    assertions = [
-      {
-        assertion = cfg.screenrc != null -> cfg.enable;
-        message = "`programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true";
-      }
+    warnings = [
+      (lib.mkIf (cfg.screenrc != null && !cfg.enable)
+        ''
+          `programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true.
+
+          This would have the effect of creating `/etc/screenrc` before 24.05,
+          but it now needs to be explicitly enabled via `programs.screen.screenrc`
+        ''
+      )
     ];
   } // lib.mkIf cfg.enable {
     environment.etc.screenrc = {
