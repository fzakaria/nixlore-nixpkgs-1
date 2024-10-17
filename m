From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lomiri.trust-store: fix build for glog 0.7.1
Date: Thu, 17 Oct 2024 02:35:45 +0000
Message-ID: <349183.patch.7d47e4016feb@nixpkgs.nixlore.dev>
In-Reply-To: <349183@nixpkgs.nixlore.dev>
References: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183/commits/7d47e4016feb520dd28ecf7b50a54d292881e65e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/development/trust-store/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lomiri/development/trust-store/default.nix b/pkgs/desktops/lomiri/development/trust-store/default.nix
index 0e86eac2d610..9610397d50c2 100644
--- a/pkgs/desktops/lomiri/development/trust-store/default.nix
+++ b/pkgs/desktops/lomiri/development/trust-store/default.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "option(ENABLE_WERROR \"Treat all build warnings as errors\" ON)" \
+                     "option(ENABLE_WERROR \"Treat all build warnings as errors\" ON)
+                      add_compile_definitions(GLOG_USE_GLOG_EXPORT)"
+
     # pkg-config patching hook expects prefix variable
     substituteInPlace data/trust-store.pc.in \
       --replace-fail 'libdir=''${exec_prefix}' 'libdir=''${prefix}' \
