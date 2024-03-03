From: "Ben Kaylor" <41012641+KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Create package.nix
Date: Sun, 03 Mar 2024 04:01:49 +0000
Message-ID: <292946.patch.8c8705b365df@nixpkgs.nixlore.dev>
In-Reply-To: <292946@nixpkgs.nixlore.dev>
References: <292946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292946/commits/8c8705b365dfb42240f48a63feff39f2043149a3
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/fflogs/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ff/fflogs/package.nix

diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
new file mode 100644
index 000000000000..a80e3f3f2c5d
--- /dev/null
+++ b/pkgs/by-name/ff/fflogs/package.nix
@@ -0,0 +1,18 @@
+let
+  version = "8.3.4";
+in { lib, appimageTools, fetchurl }:
+appimageTools.wrapType2 {
+  name = "fflogs";
+  src = fetchurl {
+    url = "https://github.com/RPGLogs/Uploaders-fflogs/releases/download/v${version}/fflogs-v${version}.AppImage";
+    sha256 = "uYV2uB0rjlzBJCtAknOPXHugA5JZVxToHICtZuNY/lE=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/RPGLogs/Uploaders-fflogs";
+    description = "Log uploader for fflogs.com";
+    license = with licenses; free;
+    platforms = with platforms; unix;
+    maintainers = with maintainers; [ bkaylor ];
+  };
+}
