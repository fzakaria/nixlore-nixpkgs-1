From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.ancp-bids: enable fixVersioneerSourcesHook
Date: Wed, 18 Jun 2025 13:55:25 +0000
Message-ID: <417859.patch.80e1dc85a4f0@nixpkgs.nixlore.dev>
In-Reply-To: <417859@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859/commits/80e1dc85a4f005dcfba792b7ec081f31ea855a0d
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix resulting hash, which now matches the current tarball.
---
 pkgs/development/python-modules/ancp-bids/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ancp-bids/default.nix b/pkgs/development/python-modules/ancp-bids/default.nix
index 10a184ca67cd..b4d9c92a23a1 100644
--- a/pkgs/development/python-modules/ancp-bids/default.nix
+++ b/pkgs/development/python-modules/ancp-bids/default.nix
@@ -7,6 +7,7 @@
   setuptools,
   numpy,
   pandas,
+  fixVersioneerSourcesHook,
 }:
 
 buildPythonPackage rec {
@@ -21,7 +22,8 @@ buildPythonPackage rec {
     owner = "ANCPLabOldenburg";
     repo = "ancp-bids";
     tag = version;
-    hash = "sha256-n8QfQ2PGdAO6kTfkbFpj3f2gYa3vwuYg+vPpZlGNpb0=";
+    hash = "sha256-dfk7AILVWXCvA12l6RrrUIR93A8nT0kn/tZT/cN63ZU=";
+    nativeBuildInputs = [ fixVersioneerSourcesHook ];
   };
 
   build-system = [ setuptools ];
