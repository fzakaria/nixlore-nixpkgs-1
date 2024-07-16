From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] lib/flake-version-info: use version-info-fixup
Date: Tue, 16 Jul 2024 20:50:17 +0000
Message-ID: <327740.patch.93f340d1031d@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/93f340d1031d8af226b7ff70325e82bc2b4438ed
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/flake-version-info.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/lib/flake-version-info.nix b/lib/flake-version-info.nix
index de15be94bee8..d6033d163980 100644
--- a/lib/flake-version-info.nix
+++ b/lib/flake-version-info.nix
@@ -9,12 +9,8 @@
 
 self: # from the flake
 
-finalLib: prevLib: # lib overlay
-
-{
-  trivial = prevLib.trivial // {
-    versionSuffix =
-      ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
-    revisionWithDefault = default: self.rev or default;
-  };
+import ./version-info-fixup.nix {
+  versionSuffix = lib:
+    ".${lib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
+  revision = default: self.rev or default;
 }
