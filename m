From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimPackages.wcwidth: init at 0.1.3
Date: Sat, 25 Nov 2023 21:59:12 +0000
Message-ID: <269997.patch.598cf7995726@nixpkgs.nixlore.dev>
In-Reply-To: <269997@nixpkgs.nixlore.dev>
References: <269997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269997/commits/598cf7995726ea40e7ffcc14b560c218cae0d506
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/wcwidth/default.nix          | 20 +++++++++++++++++++
 pkgs/top-level/nim-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/nim-packages/wcwidth/default.nix

diff --git a/pkgs/development/nim-packages/wcwidth/default.nix b/pkgs/development/nim-packages/wcwidth/default.nix
new file mode 100644
index 000000000000..e154aec02310
--- /dev/null
+++ b/pkgs/development/nim-packages/wcwidth/default.nix
@@ -0,0 +1,20 @@
+{ lib, pkgs, buildNimPackage, fetchFromGitHub }:
+
+buildNimPackage (finalAttrs: {
+  pname = "wcwidth";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "shoyu777";
+    repo = "wcwidth-nim";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VuLaocfWV4/96+xiNr1US6f8UFySfidrqq8zuTD1aRk=";
+  };
+
+  meta = finalAttrs.src.meta // (with lib; {
+    description = "Implementation of wcwidth with Nim";
+    homepage = "https://github.com/shoyu777/wcwidth-nim";
+    license = licenses.mit;
+    maintainers = [ maintainers.joachimschmidt557 ];
+  });
+})
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 8c1375935ea6..c6df609612ed 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -143,6 +143,8 @@ lib.makeScope newScope (self:
 
     vmath = callPackage ../development/nim-packages/vmath { };
 
+    wcwidth = callPackage ../development/nim-packages/wcwidth { };
+
     ws = callPackage ../development/nim-packages/ws { };
 
     x11 = callPackage ../development/nim-packages/x11 { };
