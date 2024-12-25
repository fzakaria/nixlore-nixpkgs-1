From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] managerio: init 24.12.23.1999
Date: Wed, 25 Dec 2024 03:06:11 +0000
Message-ID: <368056.patch.b245bea6d233@nixpkgs.nixlore.dev>
In-Reply-To: <368056@nixpkgs.nixlore.dev>
References: <368056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368056/commits/b245bea6d2332110ccae936bce0645b8689a2f4f
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managerio/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ma/managerio/package.nix

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
new file mode 100644
index 000000000000..4c72bf5be4ac
--- /dev/null
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 rec {
+  pname = "manager";
+  version = "24.12.23.1999";
+  src = fetchurl {
+    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
+    hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
+  };
+  meta = {
+    description = "Accounting software. Available for Windows, Mac and Linux.";
+    homepage = "https://github.com/Manager-io/Manager";
+    maintainers = with lib.maintainers; [ darwincereska ];
+  };
+}
\ No newline at end of file
