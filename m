From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fitter: fix Darwin pytest failure with env.MPLBACKEND = "Agg"
Date: Thu, 14 Nov 2024 09:45:21 +0000
Message-ID: <355869.patch.9715a1235a9d@nixpkgs.nixlore.dev>
In-Reply-To: <355869@nixpkgs.nixlore.dev>
References: <355869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355869/commits/9715a1235a9d695bfee446942b58d074ce9500b7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code: claude-opus-4.8
---
 pkgs/development/python-modules/fitter/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/fitter/default.nix b/pkgs/development/python-modules/fitter/default.nix
index 669a6fe335fa..f1ddca1af98f 100644
--- a/pkgs/development/python-modules/fitter/default.nix
+++ b/pkgs/development/python-modules/fitter/default.nix
@@ -57,6 +57,13 @@ buildPythonPackage (finalAttrs: {
     pytest-xdist
   ];
 
+  env = {
+    # Use the non-interactive matplotlib backend Agg.
+    # Matplotlib doesn't switch backends smartly on Darwin builders
+    # and aborts in the sandbox after WindowServer connection failed.
+    MPLBACKEND = "Agg";
+  };
+
   pythonImportsCheck = [
     "fitter"
   ];
