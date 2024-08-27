From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: apply patch for CVE-2024-8113
Date: Tue, 27 Aug 2024 02:18:11 +0000
Message-ID: <337614.patch.08e5e55c2a2e@nixpkgs.nixlore.dev>
In-Reply-To: <337614@nixpkgs.nixlore.dev>
References: <337614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337614/commits/08e5e55c2a2e27e43ee3dab85828a3dac87ad705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20240823-release-2024-7-1/
---
 pkgs/by-name/pr/pretix/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index a45fdbdf2ff3..15167a4383a2 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -2,6 +2,7 @@
 , buildNpmPackage
 , fetchFromGitHub
 , fetchPypi
+, fetchpatch2
 , nodejs
 , python3
 , gettext
@@ -65,6 +66,12 @@ python.pkgs.buildPythonApplication rec {
     # Discover pretix.plugin entrypoints during build and add them into
     # INSTALLED_APPS, so that their static files are collected.
     ./plugin-build.patch
+
+    (fetchpatch2 {
+      name = "CVE-2024-8113.patch";
+      url = "https://github.com/pretix/pretix/commit/0f44a2ad4e170882dbe6b9d95dba6c36e4e181cf.patch";
+      hash = "sha256-N5Fvf7tfZvtqDy7fO7sPBhtew8uGFLzK+kVO/hMgEIY=";
+    })
   ];
 
   postPatch = ''
