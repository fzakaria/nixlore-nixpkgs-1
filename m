From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oath-toolkit: migrate to `pkgs/by-name` overlay
Date: Mon, 07 Oct 2024 18:59:13 +0000
Message-ID: <347151.patch.aff26a968208@nixpkgs.nixlore.dev>
In-Reply-To: <347151@nixpkgs.nixlore.dev>
References: <347151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347151/commits/aff26a96820871f70b1373f6fe68d1cf07f12178
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 001181d49e306a8a5aed7f22ee583c9136af95da)
---
 pkgs/by-name/oa/oath-toolkit/package.nix     | 31 ++++++++++++++++++++
 pkgs/tools/security/oath-toolkit/default.nix | 31 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/oa/oath-toolkit/package.nix
 delete mode 100644 pkgs/tools/security/oath-toolkit/default.nix

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
new file mode 100644
index 000000000000..1e5b418c3f46
--- /dev/null
+++ b/pkgs/by-name/oa/oath-toolkit/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, nix-update-script, pam, xmlsec }:
+
+let
+  # TODO: Switch to OpenPAM once https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26 is addressed upstream
+  securityDependency =
+    if stdenv.isDarwin then xmlsec
+    else pam;
+
+in stdenv.mkDerivation rec {
+  pname = "oath-toolkit";
+  version = "2.6.11";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-/FEqSltG9MQ6sFhsMYn+zk1U9+ZJOX1voeI0KEMeLLQ=";
+  };
+
+  buildInputs = [ securityDependency ];
+
+  configureFlags = lib.optionals stdenv.isDarwin [ "--disable-pam" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Components for building one-time password authentication systems";
+    homepage = "https://www.nongnu.org/oath-toolkit/";
+    maintainers = with maintainers; [ schnusch ];
+    platforms = with platforms; linux ++ darwin;
+    mainProgram = "oathtool";
+  };
+}
diff --git a/pkgs/tools/security/oath-toolkit/default.nix b/pkgs/tools/security/oath-toolkit/default.nix
deleted file mode 100644
index 1e5b418c3f46..000000000000
--- a/pkgs/tools/security/oath-toolkit/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchurl, nix-update-script, pam, xmlsec }:
-
-let
-  # TODO: Switch to OpenPAM once https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26 is addressed upstream
-  securityDependency =
-    if stdenv.isDarwin then xmlsec
-    else pam;
-
-in stdenv.mkDerivation rec {
-  pname = "oath-toolkit";
-  version = "2.6.11";
-
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-/FEqSltG9MQ6sFhsMYn+zk1U9+ZJOX1voeI0KEMeLLQ=";
-  };
-
-  buildInputs = [ securityDependency ];
-
-  configureFlags = lib.optionals stdenv.isDarwin [ "--disable-pam" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Components for building one-time password authentication systems";
-    homepage = "https://www.nongnu.org/oath-toolkit/";
-    maintainers = with maintainers; [ schnusch ];
-    platforms = with platforms; linux ++ darwin;
-    mainProgram = "oathtool";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7ac866ce006..5bae2b910fbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11170,8 +11170,6 @@ with pkgs;
 
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
 
-  oath-toolkit = callPackage ../tools/security/oath-toolkit { };
-
   oatpp = callPackage ../development/libraries/oatpp { };
 
   obex_data_server = callPackage ../tools/bluetooth/obex-data-server { };
