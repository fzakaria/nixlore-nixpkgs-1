From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffoscope: disable fsimage tests for now
Date: Fri, 05 Jan 2024 16:42:25 +0000
Message-ID: <278954.patch.e3d92d50b588@nixpkgs.nixlore.dev>
In-Reply-To: <278954@nixpkgs.nixlore.dev>
References: <278954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278954/commits/e3d92d50b58862c89257128ae63c08b8119cbb21
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They seem to be broken upstream
---
 pkgs/tools/misc/diffoscope/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 4636266e0279..a159f9941817 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -254,6 +254,9 @@ python3.pkgs.buildPythonApplication rec {
     # fails due to https://github.com/NixOS/nixpkgs/issues/256896
     # should be removed once that issue is resolved in coreboot or diffoscope
     "tests/comparators/test_cbfs.py"
+
+    # Broken
+    "tests/comparators/test_fsimage.py"
   ]
   # Flaky tests on Darwin
   ++ lib.optionals stdenv.isDarwin [
