From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet-pilot: init at 1.31.0
Date: Wed, 14 Aug 2024 00:00:38 +0000
Message-ID: <334500.patch.6c72a4ac12dd@nixpkgs.nixlore.dev>
In-Reply-To: <334500@nixpkgs.nixlore.dev>
References: <334500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334500/commits/6c72a4ac12dd8ceabec46346c8f21d5e298a5411
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jet-pilot/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/je/jet-pilot/package.nix

diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
new file mode 100644
index 000000000000..24692eba7f7b
--- /dev/null
+++ b/pkgs/by-name/je/jet-pilot/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "jet-pilot";
+  version = "1.31.0";
+
+  src = fetchurl {
+    url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/jet-pilot_${version}_amd64.AppImage";
+    hash = "sha256-jhy8BfCZ0Z4T3lGrxTmSGw+fSDVzTIuvyJftpwMcYo0=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  meta = {
+    description = "Open-source Kubernetes desktop client that focuses on less clutter, speed and good looks";
+    homepage = "https://jet-pilot.app/";
+    changelog = "https://github.com/unxsist/jet-pilot/releases";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "jet-pilot";
+  };
+}
