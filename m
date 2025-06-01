From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typedunits: exclude test on aarch64 (was aarch)
Date: Sun, 01 Jun 2025 18:04:04 +0000
Message-ID: <412990.patch.ca07919f7a34@nixpkgs.nixlore.dev>
In-Reply-To: <412990@nixpkgs.nixlore.dev>
References: <412990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412990/commits/ca07919f7a34ae16bc5be2accaeba5ec1d3cf6c5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was disabled for aarch, but broke when tested on aarch64-linux.
---
 pkgs/development/python-modules/typedunits/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
index 941db335c3e0..0df43bd2e09b 100644
--- a/pkgs/development/python-modules/typedunits/default.nix
+++ b/pkgs/development/python-modules/typedunits/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isAarch [
+  disabledTests = lib.optionals stdenv.hostPlatform.isAarch64 [
     # Rounding differences
     "test_float_to_twelths_frac"
   ];
