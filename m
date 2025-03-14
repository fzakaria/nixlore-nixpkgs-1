From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backgroundremover: Unbreak by pinning moviepy
Date: Fri, 14 Mar 2025 22:05:11 +0000
Message-ID: <389956.patch.68c548441cc0@nixpkgs.nixlore.dev>
In-Reply-To: <389956@nixpkgs.nixlore.dev>
References: <389956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389956/commits/68c548441cc0dc0a3efc3eb7dc7f8c90b23dd34c
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #386099
---
 pkgs/by-name/ba/backgroundremover/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index 3c9eab61566a..41a5d7cf4718 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -8,6 +8,21 @@
 }:
 
 let
+  moviepy = python3.pkgs.moviepy.overridePythonAttrs (old: rec {
+    version = "1.0.3";
+    src = fetchFromGitHub {
+      owner = "Zulko";
+      repo = "moviepy";
+      tag = "v${version}";
+      hash = "sha256-l7AwzAKSaEV+pPbltKgwllK6X54oruU2w0AvoCsrESE=";
+    };
+    postPatch = ''
+      substituteInPlace setup.py \
+        --replace-fail "decorator>=4.0.2,<5.0" "decorator>=4.0.2,<6.0"
+    '';
+    doCheck = false;
+  });
+
   p = python3.pkgs;
   self = p.buildPythonApplication rec {
     pname = "backgroundremover";
@@ -52,7 +67,7 @@ let
       p.hsh
       p.idna
       p.more-itertools
-      p.moviepy
+      moviepy
       p.numpy
       p.pillow
       p.pymatting
