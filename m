From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio-kes: Init at 2025-03-12T09-35-18Z
Date: Sat, 03 May 2025 09:33:52 +0000
Message-ID: <403852.patch.3f3927f752db@nixpkgs.nixlore.dev>
In-Reply-To: <403852@nixpkgs.nixlore.dev>
References: <403852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403852/commits/3f3927f752db87750ad82977bcc69eb8b628aa01
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minio-kes/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/mi/minio-kes/package.nix

diff --git a/pkgs/by-name/mi/minio-kes/package.nix b/pkgs/by-name/mi/minio-kes/package.nix
new file mode 100644
index 000000000000..9f39826f4961
--- /dev/null
+++ b/pkgs/by-name/mi/minio-kes/package.nix
@@ -0,0 +1,27 @@
+{
+  buildGo124Module,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGo124Module rec {
+  pname = "minio-kes";
+  version = "2025-03-12T09-35-18Z";
+
+  src = fetchFromGitHub {
+    owner = "minio";
+    repo = "kes";
+    rev = version;
+    hash = "sha256-S2RdYe07MbQ2xTJLOHYG7rHWxzEeZn6JwjyuWDbkTkY=";
+  };
+
+  vendorHash = "sha256-+n1yiAD7STcf73fpkQEPczHK0Pv2ESkdBE8KA4pNsBk=";
+
+  meta = with lib; {
+    homepage = "https://min.io/docs/kes/concepts/";
+    description = "Key Managament Server for Object Storage and more";
+    license = licenses.agpl3Plus;
+    teams = [ teams.helsinki-systems ];
+    mainProgram = "kes";
+  };
+}
