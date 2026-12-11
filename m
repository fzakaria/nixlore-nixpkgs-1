From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelane: fix compatibility with OpenROAD 26Q4
Date: Fri, 11 Dec 2026 15:25:51 +0000
Message-ID: <600853.patch.68a9ef788bd0@nixpkgs.nixlore.dev>
In-Reply-To: <600853@nixpkgs.nixlore.dev>
References: <600853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600853/commits/68a9ef788bd0ab853661e8b2b8324f04aefa94ba
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.5, claude-sonnet-5-5)
Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index a628a622a9d9..3838fafa0065 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
 
   # nativeBuildInputs
@@ -33,6 +34,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-/vJzgyBtaBqN2pfTz7gt+a6eXma09one5wZdN30sa3I=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "openroad-26Q4.patch";
+      url = "https://github.com/librelane/librelane/commit/750a6cf15bfc.patch";
+      excludes = [
+        ".github/*"
+        ".gitignore"
+        "Changelog.md"
+        "flake.nix"
+        "nix/*"
+        "pyproject.toml"
+        "test/*"
+        # only cosmetic changes, and does not apply
+        "librelane/scripts/odbpy/power_utils.py"
+      ];
+      hash = "sha256-8yb6d9z+zULEAGKG336vfaecQilFrBddSnp6ttHDjk8=";
+    })
+  ];
+
   build-system = [
     python3Packages.poetry-core
   ];
