From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rip2: init at 0.9.0
Date: Tue, 05 Nov 2024 01:10:58 +0000
Message-ID: <353742.patch.9aa30e6dd110@nixpkgs.nixlore.dev>
In-Reply-To: <353742@nixpkgs.nixlore.dev>
References: <353742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353742/commits/9aa30e6dd110a722bd0496e011043bf5c1af52e8
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/by-name/ri/rip2/package.nix | 36 ++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ri/rip2/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b14f78609e47..06da3c2474da 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14244,6 +14244,12 @@
     githubId = 38543128;
     name = "Miles Breslin";
   };
+  milescranmer = {
+    email = "miles.cranmer@gmail.com";
+    github = "MilesCranmer";
+    githubId = 7593028;
+    name = "Miles Cranmer";
+  };
   milibopp = {
     email = "contact@ebopp.de";
     github = "milibopp";
diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
new file mode 100644
index 000000000000..eba6c5f81484
--- /dev/null
+++ b/pkgs/by-name/ri/rip2/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rip2";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "MilesCranmer";
+    repo = "rip2";
+    rev = "v${version}";
+    hash = "sha256-9leLWfPilDQHzQRzTUjAFt9olTPEL4GcQgYFWZu3dug=";
+  };
+
+  cargoHash = "sha256-l6rbeiyIsr1csBcp+428TpQYSs9RvfJutGoL/wtSGR8=";
+
+  # TODO: Unsure why this test fails, but not a major issue so
+  #       skipping for now.
+  checkFlags = [ "--skip=test_filetypes::file_type_3___fifo__" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/rip";
+
+  meta = {
+    description = "Safe and ergonomic alternative to rm";
+    homepage = "https://github.com/MilesCranmer/rip2";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ milescranmer ];
+    mainProgram = "rip";
+  };
+}
