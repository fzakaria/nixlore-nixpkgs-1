From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] manager-io: init at 24.12.23.1999
Date: Wed, 25 Dec 2024 17:02:42 +0000
Message-ID: <368162.patch.29ac0ebf2549@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/29ac0ebf2549631b411f17e15b21e85e8e0f7db6
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ma/manager-io/package.nix

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
new file mode 100644
index 000000000000..e9f4818daddb
--- /dev/null
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 rec {
+  pname = "manager-io";
+  version = "24.12.23.1999";
+  src = fetchurl {
+    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
+    hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
+  };
+  meta = {
+    description = "Accounting software for Windows, Mac and Linux";
+    homepage = "https://www.manager.io";
+    maintainers = with lib.maintainers; [ darwincereska ];
+    license = with lib.licenses; [ unfree ]; # Unspecified freeware
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+  };
+}
