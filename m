From: "savedram" <michael.savedra@ovo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clipse: init at 0.0.6
Date: Wed, 13 Mar 2024 16:45:18 +0000
Message-ID: <295647.patch.8446a7c6b7c1@nixpkgs.nixlore.dev>
In-Reply-To: <295647@nixpkgs.nixlore.dev>
References: <295647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295647/commits/8446a7c6b7c12a2139a5addf0ef6859f9cb0d2e5
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clipse: removed trailing whitespace from package.nix

clipse: refactored nix package

clipse: updated maintainer and license in package.nix

clipse: removed trailing whitespace from package.nix

clipse: updated application hash in package.nix

clipse: reformatted package.nix

clipse: reformatted package.nix maintainer

clipse: reformatted package.nix maintainer

clipse: removed superflous line from package.nix and reworded description
(cherry picked from commit 9e570d09eb38fee56645ffbfb27dcce34c2e158a)
---
 pkgs/by-name/cl/clipse/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/cl/clipse/package.nix

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
new file mode 100644
index 000000000000..af4b96385d16
--- /dev/null
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "clipse";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "savedra1";
+    repo = "clipse";
+    rev = "v${version}";
+    hash = "sha256-DLvYTPlLkp98zCzmbeL68B7mHl7RY3ee9rL30vYm5Ow=";
+  };
+
+  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
+
+  meta = {
+    description = "Useful clipboard manager TUI for Unix";
+    homepage = "https://github.com/savedra1/clipse";
+    license = lib.licenses.mit;
+    mainProgram = "clipse";
+    maintainers = [ lib.maintainers.savedra1 ];
+  };
+}
