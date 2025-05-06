From: "Cory Schwartz" <cory.is.evil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] space2meta: init at 0.2.0
Date: Tue, 06 May 2025 21:07:07 +0000
Message-ID: <404752.patch.cbeb6f7de7aa@nixpkgs.nixlore.dev>
In-Reply-To: <404752@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752/commits/cbeb6f7de7aaa58e8f54a868aa2ae1a8f5273087
X-GitHub-Login: coryschwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interception-tools/space2meta.nix         | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/interception-tools/space2meta.nix

diff --git a/pkgs/tools/inputmethods/interception-tools/space2meta.nix b/pkgs/tools/inputmethods/interception-tools/space2meta.nix
new file mode 100644
index 000000000000..c61776171a92
--- /dev/null
+++ b/pkgs/tools/inputmethods/interception-tools/space2meta.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "space2meta";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    group = "interception";
+    owner = "linux/plugins";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-MvpIe230I0TNzTO6ol1+DrpcFgqw0gF9Z22WMQLujb4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/interception/linux/plugins/space2meta";
+    description = "Turn your space key into the meta key (a.k.a. win key, OS key, super key) when chorded to another key (on key release only).";
+    mainProgram = "space2meta";
+    license = licenses.mit;
+    maintainers = [ maintainers.vyp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f47887d0d607..36a09922914b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2702,6 +2702,7 @@ with pkgs;
     dual-function-keys =
       callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix
         { };
+    space2meta = callPackage ../tools/inputmethods/interception-tools/space2meta.nix { };
   };
 
   blacken-docs = with python3Packages; toPythonApplication blacken-docs;
