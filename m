From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] analyzeMFT: init at 4.0.0
Date: Wed, 31 Jul 2024 15:40:19 +0000
Message-ID: <331325.patch.fa051a6fb519@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/fa051a6fb5191acc36d9dce4ecba417683fb992a
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the analyzeMFT package. See https://github.com/rowingdude/analyzeMFT for more details.
---
 pkgs/tools/security/analyzeMFT/default.nix | 24 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/security/analyzeMFT/default.nix

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
new file mode 100644
index 000000000000..5af71c5c15e0
--- /dev/null
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -0,0 +1,24 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "analyzeMFT";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "rowingdude";
+    repo = "analyzeMFT";
+    rev = "b6ed04faaf0210708fde75488d4399a1a6bd4822";
+    hash = "sha256-DeEHGlP0o9zSCPA4bERVpkgesPIF9Ln2ET8cVmYk3HY=";
+  };
+
+  meta = with lib; {
+    description = ''
+      analyzeMFT.py is designed to fully parse the MFT file from an NTFS filesystem
+      and present the results as accurately as possible in multiple formats.'';
+    homepage = "https://github.com/rowingdude/analyzeMFT";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ MikeHorn-git ];
+    mainProgram = "analyzeMFT";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc2d0ade9bd3..f5050bc908cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -266,6 +266,8 @@ with pkgs;
 
   altserver-linux = callPackage ../tools/misc/altserver-linux { };
 
+  analyzeMFT = pkgs.python3Packages.callPackage ../tools/security/analyzeMFT { };
+
   archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk17]; };
 
   asciicam = callPackage ../applications/video/asciicam { };
