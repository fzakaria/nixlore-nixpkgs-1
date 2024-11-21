From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] cotp: move to by-name
Date: Thu, 21 Nov 2024 07:28:14 +0000
Message-ID: <357786.patch.7e45a7e8fb08@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/7e45a7e8fb080d0cd97641287830617da49973ae
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cotp/default.nix | 30 -------------------------
 pkgs/by-name/co/cotp/package.nix        | 30 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 -
 3 files changed, 30 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/misc/cotp/default.nix
 create mode 100644 pkgs/by-name/co/cotp/package.nix

diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
deleted file mode 100644
index e7880a90412f..000000000000
--- a/pkgs/applications/misc/cotp/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, libxcb
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cotp";
-  version = "1.9.2";
-
-  src = fetchFromGitHub {
-    owner = "replydev";
-    repo = "cotp";
-    rev = "v${version}";
-    hash = "sha256-5wVIjh16AYwrzjbPgvjsQhihu/vwdQfzU2kZS6eSTWs=";
-  };
-
-  cargoHash = "sha256-DMswC+Qp6w7Dcp5YYV4EGWUylv/ouG0ukAdCdDnOA/8=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
-
-  meta = with lib; {
-    homepage = "https://github.com/replydev/cotp";
-    description = "Trustworthy, encrypted, command-line TOTP/HOTP authenticator app with import functionality";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ davsanchez ];
-    mainProgram = "cotp";
-  };
-}
diff --git a/pkgs/by-name/co/cotp/package.nix b/pkgs/by-name/co/cotp/package.nix
new file mode 100644
index 000000000000..e7880a90412f
--- /dev/null
+++ b/pkgs/by-name/co/cotp/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, libxcb
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cotp";
+  version = "1.9.2";
+
+  src = fetchFromGitHub {
+    owner = "replydev";
+    repo = "cotp";
+    rev = "v${version}";
+    hash = "sha256-5wVIjh16AYwrzjbPgvjsQhihu/vwdQfzU2kZS6eSTWs=";
+  };
+
+  cargoHash = "sha256-DMswC+Qp6w7Dcp5YYV4EGWUylv/ouG0ukAdCdDnOA/8=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
+
+  meta = with lib; {
+    homepage = "https://github.com/replydev/cotp";
+    description = "Trustworthy, encrypted, command-line TOTP/HOTP authenticator app with import functionality";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ davsanchez ];
+    mainProgram = "cotp";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b01b2fdc907..af30ad35f7c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -291,7 +291,6 @@ with pkgs;
   };
 
 
-  cotp = callPackage ../applications/misc/cotp { };
 
   cope = callPackage ../by-name/co/cope/package.nix {
     perl = perl538;
