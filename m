From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-se: init at 0.1.4
Date: Mon, 17 Feb 2025 19:20:21 +0000
Message-ID: <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902/commits/0012df53404ccaf45407b356a01db4403bb5d09d
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 11 ++++
 pkgs/by-name/ag/age-plugin-se/package.nix | 63 +++++++++++++++++++++++
 pkgs/by-name/ag/age/package.nix           |  2 +
 3 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-se/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5b22f2d6af7..0a05226b6fd6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18055,6 +18055,12 @@
     githubId = 817073;
     name = "Yc. Shen";
   };
+  onnimonni = {
+    email = "onni@flaky.build";
+    github = "onnimonni";
+    githubId = 5691777;
+    name = "Onni Hakala";
+  };
   onny = {
     email = "onny@project-insanity.org";
     github = "onny";
@@ -20386,6 +20392,11 @@
     githubId = 4196789;
     name = "Nathan Ringo";
   };
+  remko = {
+    github = "remko";
+    githubId = 12300;
+    name = "Remko Tronçon";
+  };
   remyvv = {
     name = "Remy van Velthuijsen";
     email = "remy@remysplace.de";
diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
new file mode 100644
index 000000000000..1be525dfd59d
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  swiftPackages,
+  swift,
+  swiftpm,
+  nix-update-script,
+}:
+let
+  inherit (swiftPackages) stdenv;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "age-plugin-se";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "remko";
+    repo = "age-plugin-se";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sg73DzlW4aXNbIIePZox4JkF10OfsMtPw0q/0DWwgDk=";
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  postPatch =
+    let
+      swift-crypto = fetchFromGitHub {
+        owner = "apple";
+        repo = "swift-crypto";
+        # FIXME: Update to a newer version once https://github.com/NixOS/nixpkgs/issues/343210 is fixed
+        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
+        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
+        tag = "3.7.1";
+        hash = "sha256-zxmHxTryAezgqU5qjXlFFThJlfUsPxb1KRBan4DSm9A=";
+      };
+    in
+    ''
+      ln -s ${swift-crypto} swift-crypto
+      substituteInPlace Package.swift --replace-fail 'url: "https://github.com/apple/swift-crypto.git"' 'path: "./swift-crypto"), //'
+    '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "RELEASE=1"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Age plugin for Apple's Secure Enclave";
+    homepage = "https://github.com/remko/age-plugin-se/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      onnimonni
+      remko
+    ];
+    mainProgram = "age-plugin-se";
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 5041f3ba66b5..bccae445b5ca 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   age-plugin-tpm,
+  age-plugin-se,
   age-plugin-sss,
   age-plugin-ledger,
   age-plugin-yubikey,
@@ -59,6 +60,7 @@ buildGoModule (final: {
   passthru.plugins = {
     inherit
       age-plugin-tpm
+      age-plugin-se
       age-plugin-sss
       age-plugin-ledger
       age-plugin-yubikey
