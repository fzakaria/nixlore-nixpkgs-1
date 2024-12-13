From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] Add gen package
Date: Fri, 13 Dec 2024 17:37:38 +0000
Message-ID: <364975.patch.15dfbbebb3cd@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/15dfbbebb3cd07714390412d389b13390836a65b
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An extensible project generator
---
 pkgs/by-name/ge/gen/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ge/gen/package.nix

diff --git a/pkgs/by-name/ge/gen/package.nix b/pkgs/by-name/ge/gen/package.nix
new file mode 100644
index 000000000000..2325af99be7b
--- /dev/null
+++ b/pkgs/by-name/ge/gen/package.nix
@@ -0,0 +1,26 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}: let
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "gen";
+    rev = "1b9e403c92de1b80c1e5eae31f09b93609ad3241";
+    sha256 = "sha256-DNMsuN3NVWiGJL+b2Qa0lNCp3q0xm/6yFxNUHNbURmE=";
+  };
+in
+  rustPlatform.buildRustPackage {
+    pname = "gen";
+    version = "1.0.0";
+    inherit src;
+
+    cargoLock.lockFile = "${src}/Cargo.lock";
+
+    meta = with lib; {
+      description = "An extensible project generator";
+      homepage = "https://github.com/NewDawn0/gen";
+      maintainers = with maintainers; [NewDawn0];
+      license = licenses.mit;
+    };
+  }
