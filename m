From: "Zax71" <67716263+zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sacnview: init at 2.1.3
Date: Sun, 29 Jun 2025 12:40:08 +0000
Message-ID: <420973.patch.28c40fd39429@nixpkgs.nixlore.dev>
In-Reply-To: <420973@nixpkgs.nixlore.dev>
References: <420973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420973/commits/28c40fd39429bc73fa8365dec5e8a434fa03bdf1
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sacnview/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/sa/sacnview/package.nix

diff --git a/pkgs/by-name/sa/sacnview/package.nix b/pkgs/by-name/sa/sacnview/package.nix
new file mode 100644
index 000000000000..4be6e2227711
--- /dev/null
+++ b/pkgs/by-name/sa/sacnview/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "sacnview";
+  version = "2.1.3";
+
+  src = fetchurl {
+    url = "https://github.com/docsteer/sacnview/releases/download/v${version}/sACNView_${version}-x86_64.AppImage";
+    hash = "sha256-9YmTYmrlGq5uJ8MWLRSEb4wtK834kURcAESH87JO4OA=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  meta = {
+    description = "a tool for monitoring and sending the Streaming ACN lighting control protocol used in theatres, TV studios and architectural systems.";
+    changelog = "https://github.com/docsteer/sacnview/releases/tag/${version}";
+    homepage = "https://sacnview.org/";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ zax71 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sacnview";
+  };
+}
