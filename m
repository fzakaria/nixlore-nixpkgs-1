From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.flaxlib: fix build
Date: Sun, 12 Jan 2025 11:52:37 +0000
Message-ID: <373159.patch.fb4974c5ed69@nixpkgs.nixlore.dev>
In-Reply-To: <373159@nixpkgs.nixlore.dev>
References: <373159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373159/commits/fb4974c5ed6963da27cfe46a9cffc39847de0f67
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flaxlib/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
index bb49634b6034..1a3a35ac30c5 100644
--- a/pkgs/development/python-modules/flaxlib/default.nix
+++ b/pkgs/development/python-modules/flaxlib/default.nix
@@ -49,6 +49,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  env = {
+    # https://github.com/google/flax/issues/4491
+    # Upstream should update Cargo.lock
+    # Enabling `PYO3_USE_ABI3_FORWARD_COMPATIBILITY` allows us to temporarily avoid the issue
+    PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;
+  };
+
   # This package does not have tests (yet ?)
   doCheck = false;
 
