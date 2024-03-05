From: "savedram" <michael.savedra@ovo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] Added initial release for clipse | v0.0.6 | I am looking to grow and maintain this project for a long time.
Date: Tue, 05 Mar 2024 16:49:48 +0000
Message-ID: <293538.patch.fcaa8c34a544@nixpkgs.nixlore.dev>
In-Reply-To: <293538@nixpkgs.nixlore.dev>
References: <293538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293538/commits/fcaa8c34a544d2ab5df05a637d01e9f86076777c
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/clipse/default.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/applications/misc/clipse/default.nix

diff --git a/pkgs/applications/misc/clipse/default.nix b/pkgs/applications/misc/clipse/default.nix
new file mode 100644
index 000000000000..917a2eae0561
--- /dev/null
+++ b/pkgs/applications/misc/clipse/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  pname = "clipse";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "savedra1";
+    repo = "clipse";
+    rev = "v0.0.6";
+    hash = "sha256-zCsSfnZbhOYe1ysnGFO6VYZKVYCNZY0DvP2FB3EXFDM=";
+  };
+
+  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
+
+  meta = with lib; {
+    description = "A useful clipboard manager TUI for Unix.";
+    homepage = "https://github.com/savedra1/clipse";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ "savedra1" ];
+    mainProgram = "clipse";
+  };
+}
