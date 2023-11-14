From: "iko" <mail@iko.soy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elm-i18next-gen: init at 1.1.0
Date: Tue, 14 Nov 2023 13:27:50 +0000
Message-ID: <267454.patch.80515b1a17f0@nixpkgs.nixlore.dev>
In-Reply-To: <267454@nixpkgs.nixlore.dev>
References: <267454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267454/commits/80515b1a17f03bc5abcb303b078e75e11b24a77f
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  2 ++
 .../elm/packages/elm-i18next-gen.nix          | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-i18next-gen.nix

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index b72d418a97dc..9ee8a7561f0e 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -142,6 +142,8 @@ in lib.makeScope pkgs.newScope (self: with self; {
 
   elm-test-rs = callPackage ./packages/elm-test-rs.nix { };
 
+  elm-i18next-gen = callPackage ./packages/elm-i18next-gen.nix { };
+
   elm-test = callPackage ./packages/elm-test.nix { };
 } // (hs810Pkgs self).elmPkgs // (hs92Pkgs self).elmPkgs // (with elmLib; with (hs810Pkgs self).elmPkgs; {
   elm-verify-examples = let
diff --git a/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
new file mode 100644
index 000000000000..52103e3e0403
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
@@ -0,0 +1,26 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+
+buildNpmPackage rec {
+  pname = "elm-i18next-gen";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "yonigibbs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-RBBTJA3sEpI5nIqhifDZGldUnVvaGK2ZeYqgvccODQ0=";
+  };
+
+  npmDepsHash = "sha256-eXh73Wb5x/7DLJk5bcpn3EkCAj8of76DrRoCHNHdvxE=";
+
+  dontNpmBuild = true;
+  npmInstallFlags = "--omit=dev";
+
+  meta = with lib; {
+    description = "Code generation for elm-i18next";
+    homepage = "https://github.com/yonigibbs/elm-i18next-gen";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ilyakooo0 ];
+  };
+}
+
