From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] cotp: move by-name
Date: Thu, 21 Nov 2024 08:48:25 +0000
Message-ID: <357828.patch.339478c850e9@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/339478c850e90c0d86da082b0f731b3e1bd47563
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cotp/default.nix | 30 -------------------------
 pkgs/by-name/co/cotp/package.nix        | 30 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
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
index 9fb9b96cfbfc..52201cb74e4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -290,8 +290,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  cotp = callPackage ../applications/misc/cotp { };
-
   cope = callPackage ../by-name/co/cope/package.nix {
     perl = perl538;
     perlPackages = perl538Packages;
