From: "Dan Nixon" <dan@dan-nixon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrml2scad: init at 2023-02-06
Date: Mon, 17 Mar 2025 11:34:05 +0000
Message-ID: <390645.patch.f69dd2c9405b@nixpkgs.nixlore.dev>
In-Reply-To: <390645@nixpkgs.nixlore.dev>
References: <390645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390645/commits/f69dd2c9405b1a5009c6781c8f97a9f48ade12c6
X-GitHub-Login: DanNixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrml2scad/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/vr/vrml2scad/package.nix

diff --git a/pkgs/by-name/vr/vrml2scad/package.nix b/pkgs/by-name/vr/vrml2scad/package.nix
new file mode 100644
index 000000000000..df2c37ead6f5
--- /dev/null
+++ b/pkgs/by-name/vr/vrml2scad/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "vrml2scad";
+  version = "0-unstable-2023-02-06";
+
+  src = fetchFromGitHub {
+    owner = "agausmann";
+    repo = "vrml2scad";
+    rev = "52f47732e9f8c155d2d300c1e6d7d57f83bff744";
+    hash = "sha256-/U3hyL+z6CxCO872c+160MJ4k6yZSkZDrk4rGgTG8Vc=";
+  };
+
+  cargoHash = "sha256-O8/bGF0XYQfXCnafwTa4Wmx1mKbRgebIBYxFTyQzYeA=";
+
+  meta = {
+    description = "Translate VRML / WRL files to an OpenSCAD script";
+    homepage = "https://github.com/agausmann/vrml2scad";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ dannixon ];
+    mainProgram = "vrml2scad";
+  };
+}
