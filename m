From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] oath-toolkit: migrate to `pkgs/by-name` overlay
Date: Wed, 09 Oct 2024 08:50:01 +0000
Message-ID: <347446.patch.3f69ccadf0ec@nixpkgs.nixlore.dev>
In-Reply-To: <347446@nixpkgs.nixlore.dev>
References: <347446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347446/commits/3f69ccadf0ecf93e49e3a8fd40999d92bbf4ab12
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oath-toolkit/package.nix     | 31 ++++++++++++++++++++
 pkgs/tools/security/oath-toolkit/default.nix | 31 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/oa/oath-toolkit/package.nix
 delete mode 100644 pkgs/tools/security/oath-toolkit/default.nix

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
new file mode 100644
index 000000000000..aa4255860469
--- /dev/null
+++ b/pkgs/by-name/oa/oath-toolkit/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, nix-update-script, pam, xmlsec }:
+
+let
+  # TODO: Switch to OpenPAM once https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26 is addressed upstream
+  securityDependency =
+    if stdenv.hostPlatform.isDarwin then xmlsec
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
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-pam" ];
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
index aa4255860469..000000000000
--- a/pkgs/tools/security/oath-toolkit/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchurl, nix-update-script, pam, xmlsec }:
-
-let
-  # TODO: Switch to OpenPAM once https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26 is addressed upstream
-  securityDependency =
-    if stdenv.hostPlatform.isDarwin then xmlsec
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
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-pam" ];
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
index 93ac415ea354..8a835e19f1ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10616,8 +10616,6 @@ with pkgs;
 
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
 
-  oath-toolkit = callPackage ../tools/security/oath-toolkit { };
-
   oatpp = callPackage ../development/libraries/oatpp { };
 
   obex_data_server = callPackage ../tools/bluetooth/obex-data-server { };
