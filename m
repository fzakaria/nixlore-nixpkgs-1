From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] coldsnap: move to by-name
Date: Tue, 28 Jan 2025 12:11:44 +0000
Message-ID: <377542.patch.ba49ecec4e36@nixpkgs.nixlore.dev>
In-Reply-To: <377542@nixpkgs.nixlore.dev>
References: <377542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377542/commits/ba49ecec4e360be76bdc9c043a105d2d73064343
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coldsnap/package.nix  | 32 +++++++++++++++++++++++++++
 pkgs/tools/admin/coldsnap/default.nix | 32 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/co/coldsnap/package.nix
 delete mode 100644 pkgs/tools/admin/coldsnap/default.nix

diff --git a/pkgs/by-name/co/coldsnap/package.nix b/pkgs/by-name/co/coldsnap/package.nix
new file mode 100644
index 000000000000..d6bff3a6ae67
--- /dev/null
+++ b/pkgs/by-name/co/coldsnap/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "coldsnap";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-NYMcCLFhX7eD6GXMP9NZDXDnXDDVbcvVwhUAqmwX+ig=";
+  };
+  cargoHash = "sha256-ngkoxybl52zTH4wo+sIUtU8vtzOAp+jU1RyTO2KbCgU=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = with lib; {
+    homepage = "https://github.com/awslabs/coldsnap";
+    description = "Command line interface for Amazon EBS snapshots";
+    changelog = "https://github.com/awslabs/coldsnap/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = teams.determinatesystems.members;
+    mainProgram = "coldsnap";
+  };
+}
diff --git a/pkgs/tools/admin/coldsnap/default.nix b/pkgs/tools/admin/coldsnap/default.nix
deleted file mode 100644
index d6bff3a6ae67..000000000000
--- a/pkgs/tools/admin/coldsnap/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "coldsnap";
-  version = "0.6.2";
-
-  src = fetchFromGitHub {
-    owner = "awslabs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-NYMcCLFhX7eD6GXMP9NZDXDnXDDVbcvVwhUAqmwX+ig=";
-  };
-  cargoHash = "sha256-ngkoxybl52zTH4wo+sIUtU8vtzOAp+jU1RyTO2KbCgU=";
-
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = with lib; {
-    homepage = "https://github.com/awslabs/coldsnap";
-    description = "Command line interface for Amazon EBS snapshots";
-    changelog = "https://github.com/awslabs/coldsnap/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = teams.determinatesystems.members;
-    mainProgram = "coldsnap";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 110d56ef084c..7317c512e796 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -291,8 +291,6 @@ with pkgs;
     perlPackages = perl538Packages;
   };
 
-  coldsnap = callPackage ../tools/admin/coldsnap { };
-
   collision = callPackage ../applications/misc/collision { };
 
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
