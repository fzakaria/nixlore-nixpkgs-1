From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aws-assume-role: move to by-name
Date: Mon, 04 Nov 2024 13:32:40 +0000
Message-ID: <353643.patch.2a64a9a22a75@nixpkgs.nixlore.dev>
In-Reply-To: <353643@nixpkgs.nixlore.dev>
References: <353643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353643/commits/2a64a9a22a7540182b64b90728b0ac51cffd5145
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-assume-role/package.nix  | 37 ++++++++++++++++++++
 pkgs/tools/admin/aws-assume-role/default.nix | 37 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/aw/aws-assume-role/package.nix
 delete mode 100644 pkgs/tools/admin/aws-assume-role/default.nix

diff --git a/pkgs/by-name/aw/aws-assume-role/package.nix b/pkgs/by-name/aw/aws-assume-role/package.nix
new file mode 100644
index 000000000000..1e160919af4a
--- /dev/null
+++ b/pkgs/by-name/aw/aws-assume-role/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "aws-assume-role";
+  version = "0.3.2";
+
+  outputs = [ "out" "doc" ];
+
+  src = fetchFromGitHub {
+    owner = "remind101";
+    repo = "assume-role";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-7+9qi9lYzv1YCFhUyla+5Gqs5nBUiiazhFwiqHzMFd4=";
+  };
+
+  vendorHash = null;
+
+  postPatch = ''
+    go mod init github.com/remind101/assume-role
+  '';
+
+  postInstall = ''
+    install -Dm444 -t $out/share/doc/aws-assume-role README.md
+  '';
+
+  meta = with lib; {
+    description = "Easily assume AWS roles in your terminal";
+    homepage = "https://github.com/remind101/assume-role";
+    license = licenses.bsd2;
+    mainProgram = "assume-role";
+    maintainers = with lib.maintainers; [ williamvds ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/tools/admin/aws-assume-role/default.nix b/pkgs/tools/admin/aws-assume-role/default.nix
deleted file mode 100644
index 1e160919af4a..000000000000
--- a/pkgs/tools/admin/aws-assume-role/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-}:
-
-buildGoModule rec {
-  pname = "aws-assume-role";
-  version = "0.3.2";
-
-  outputs = [ "out" "doc" ];
-
-  src = fetchFromGitHub {
-    owner = "remind101";
-    repo = "assume-role";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-7+9qi9lYzv1YCFhUyla+5Gqs5nBUiiazhFwiqHzMFd4=";
-  };
-
-  vendorHash = null;
-
-  postPatch = ''
-    go mod init github.com/remind101/assume-role
-  '';
-
-  postInstall = ''
-    install -Dm444 -t $out/share/doc/aws-assume-role README.md
-  '';
-
-  meta = with lib; {
-    description = "Easily assume AWS roles in your terminal";
-    homepage = "https://github.com/remind101/assume-role";
-    license = licenses.bsd2;
-    mainProgram = "assume-role";
-    maintainers = with lib.maintainers; [ williamvds ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 062a4d288373..cca8b653bc79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3131,8 +3131,6 @@ with pkgs;
 
   awsume = python3Packages.callPackage ../tools/admin/awsume { };
 
-  aws-assume-role = callPackage ../tools/admin/aws-assume-role { };
-
   aws-lambda-rie = callPackage ../tools/admin/aws-lambda-runtime-interface-emulator { };
 
   aws-mfa = python3Packages.callPackage ../tools/admin/aws-mfa { };
