From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dq: migrate to by-name
Date: Mon, 28 Oct 2024 01:52:07 +0000
Message-ID: <351792.patch.2bad2a7aff2a@nixpkgs.nixlore.dev>
In-Reply-To: <351792@nixpkgs.nixlore.dev>
References: <351792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351792/commits/2bad2a7aff2ad24c91c92f55618021597d1ceb9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dq/dq/package.nix       | 33 ++++++++++++++++++++++++++++
 pkgs/tools/networking/dq/default.nix | 33 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/dq/dq/package.nix
 delete mode 100644 pkgs/tools/networking/dq/default.nix

diff --git a/pkgs/by-name/dq/dq/package.nix b/pkgs/by-name/dq/dq/package.nix
new file mode 100644
index 000000000000..93a260c1d90a
--- /dev/null
+++ b/pkgs/by-name/dq/dq/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, installShellFiles }:
+
+stdenv.mkDerivation rec {
+  pname = "dq";
+  version = "20241027";
+
+  src = fetchFromGitHub {
+    owner = "janmojzis";
+    repo = "dq";
+    rev = "refs/tags/${version}";
+    hash = "sha256-aXNj2JsSCxp3+zTF2/7SAffrzwQH+3NCppxpnPCLT4o=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 dq dqcache dqcache-makekey dqcache-start -t $out/bin
+    installManPage man/*
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Recursive DNS/DNSCurve server and comandline tool";
+    homepage = "https://github.com/janmojzis/dq";
+    changelog = "https://github.com/janmojzis/dq/releases/tag/${version}";
+    license = licenses.cc0;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/tools/networking/dq/default.nix b/pkgs/tools/networking/dq/default.nix
deleted file mode 100644
index 93a260c1d90a..000000000000
--- a/pkgs/tools/networking/dq/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, installShellFiles }:
-
-stdenv.mkDerivation rec {
-  pname = "dq";
-  version = "20241027";
-
-  src = fetchFromGitHub {
-    owner = "janmojzis";
-    repo = "dq";
-    rev = "refs/tags/${version}";
-    hash = "sha256-aXNj2JsSCxp3+zTF2/7SAffrzwQH+3NCppxpnPCLT4o=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 dq dqcache dqcache-makekey dqcache-start -t $out/bin
-    installManPage man/*
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Recursive DNS/DNSCurve server and comandline tool";
-    homepage = "https://github.com/janmojzis/dq";
-    changelog = "https://github.com/janmojzis/dq/releases/tag/${version}";
-    license = licenses.cc0;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46bc00824633..f50eefe868b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6972,8 +6972,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  dq = callPackage ../tools/networking/dq { };
-
   dool = callPackage ../tools/system/dool { };
 
   dosfstools = callPackage ../tools/filesystems/dosfstools { };
