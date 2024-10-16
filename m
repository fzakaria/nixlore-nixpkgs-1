From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nlohmann-json: migrate to pkgs/by-name, prefer "-" over "_" as name separator
Date: Wed, 16 Oct 2024 19:45:53 +0000
Message-ID: <349122.patch.d04e047a65a3@nixpkgs.nixlore.dev>
In-Reply-To: <349122@nixpkgs.nixlore.dev>
References: <349122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349122/commits/d04e047a65a3bf53a820f6759954f12852829718
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann-json/package.nix     | 48 +++++++++++++++++++
 .../libraries/nlohmann_json/default.nix       | 48 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/nl/nlohmann-json/package.nix
 delete mode 100644 pkgs/development/libraries/nlohmann_json/default.nix

diff --git a/pkgs/by-name/nl/nlohmann-json/package.nix b/pkgs/by-name/nl/nlohmann-json/package.nix
new file mode 100644
index 000000000000..339db2bb0879
--- /dev/null
+++ b/pkgs/by-name/nl/nlohmann-json/package.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+}:
+let
+  testData = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json_test_data";
+    rev = "v3.1.0";
+    hash = "sha256-bG34W63ew7haLnC82A3lS7bviPDnApLipaBjJAjLcVk=";
+  };
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "nlohmann_json";
+  version = "3.11.3";
+
+  src = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7F0Jon+1oWL7uqet5i1IgHX0fUw/+z0QwEcA3zs5xHg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DJSON_BuildTests=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
+    "-DJSON_FastTests=ON"
+    "-DJSON_MultipleHeaders=ON"
+  ] ++ lib.optional finalAttrs.finalPackage.doCheck "-DJSON_TestDataDirectory=${testData}";
+
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
+
+  # skip tests that require git or modify “installed files”
+  preCheck = ''
+    checkFlagsArray+=("ARGS=-LE 'not_reproducible|git_required'")
+  '';
+
+  postInstall = "rm -rf $out/lib64";
+
+  meta = with lib; {
+    description = "JSON for Modern C++";
+    homepage = "https://json.nlohmann.me";
+    changelog = "https://github.com/nlohmann/json/blob/develop/ChangeLog.md";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
deleted file mode 100644
index 339db2bb0879..000000000000
--- a/pkgs/development/libraries/nlohmann_json/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-}:
-let
-  testData = fetchFromGitHub {
-    owner = "nlohmann";
-    repo = "json_test_data";
-    rev = "v3.1.0";
-    hash = "sha256-bG34W63ew7haLnC82A3lS7bviPDnApLipaBjJAjLcVk=";
-  };
-in stdenv.mkDerivation (finalAttrs: {
-  pname = "nlohmann_json";
-  version = "3.11.3";
-
-  src = fetchFromGitHub {
-    owner = "nlohmann";
-    repo = "json";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7F0Jon+1oWL7uqet5i1IgHX0fUw/+z0QwEcA3zs5xHg=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [
-    "-DJSON_BuildTests=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
-    "-DJSON_FastTests=ON"
-    "-DJSON_MultipleHeaders=ON"
-  ] ++ lib.optional finalAttrs.finalPackage.doCheck "-DJSON_TestDataDirectory=${testData}";
-
-  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
-
-  # skip tests that require git or modify “installed files”
-  preCheck = ''
-    checkFlagsArray+=("ARGS=-LE 'not_reproducible|git_required'")
-  '';
-
-  postInstall = "rm -rf $out/lib64";
-
-  meta = with lib; {
-    description = "JSON for Modern C++";
-    homepage = "https://json.nlohmann.me";
-    changelog = "https://github.com/nlohmann/json/blob/develop/ChangeLog.md";
-    license = licenses.mit;
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e53e81f443bf..286d704d0085 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1137,6 +1137,7 @@ mapAliases {
   nixops_unstable = throw "nixops_unstable has been replaced. Please use for example 'nixops_unstable_minimal.withPlugins (ps: [ ps.nixops-gce ps.nixops-encrypted-links ])' instead"; # Added 2024-02-28
 
   nixosTest = testers.nixosTest; # Added 2022-05-05
+  nlohmann_json = nlohmann-json; # Added 2024-10-16
   nmap-unfree = nmap; # Added 2021-04-06
   nodejs_14 = throw "nodejs_14 has been removed as it is EOL."; # Added 2023-10-30
   nodejs-slim_14 = throw "nodejs-slim_14 has been removed as it is EOL."; # Added 2023-10-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 238e7c59f004..133f6084d476 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22212,8 +22212,6 @@ with pkgs;
 
   nikto = callPackage ../tools/networking/nikto { };
 
-  nlohmann_json = callPackage ../development/libraries/nlohmann_json { };
-
   nng = callPackage ../development/libraries/nng { };
 
   nntp-proxy = callPackage ../applications/networking/nntp-proxy { };
